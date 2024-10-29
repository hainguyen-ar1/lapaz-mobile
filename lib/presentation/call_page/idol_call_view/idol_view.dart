import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:io' show Platform;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/data/model/call/room_call.res.dart';
import 'package:lapaz/data/model/call/user_mute.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

import '../../cubit/listen.background.call.cubit.dart';
import 'idol_view_cubit.dart';

class IdolVrmCallView extends StatefulWidget {
  final Stream<bool?>? streamTalking;
  final Stream<int?>? volumePartnerTalking;
  final Stream<MicUserUid?>? userRemoteMute;
  const IdolVrmCallView(
      {super.key,
      this.streamTalking,
      this.volumePartnerTalking,
      this.userRemoteMute});

  @override
  State<IdolVrmCallView> createState() => _IdolVrmCallViewState();
}

class _IdolVrmCallViewState extends State<IdolVrmCallView> {
  late InAppWebViewController? _controller;
  StreamSubscription<RoomCallFirebase>? _listen;
  bool isTalking = false;
  @override
  void initState() {
    super.initState();
    _controller = context.read<CustomerCallCubit>().controller;
    var roomId = context.read<CustomerCallCubit>().state.channelName;
    _listen = context
        .read<CustomerCallCubit>()
        .listenRoomFirebase(
          roomId: roomId,
        )
        .listen((event) {
      print('---change: ${event.toJson()}');
      context.read<CustomerCallCubit>().emitUidTalentAndAdminFromFirebaseChange(
          uidTalent: event.agoraUidIdol ?? '',
          uidAdmin: event.agoraUidAdmin ?? '');

      context.read<CustomerCallCubit>().changeVrm(roomCallFirebase: event);
    });
    widget.volumePartnerTalking?.listen((event) {
      print('voiceee listen volume $event');
      if ((event ?? 0) > 10) {
        var volume = normalizeValue(value: event ?? 0);
        _controller?.evaluateJavascript(source: """
                                  window.dispatchEvent(new CustomEvent("startTalking", {detail: ${jsonEncode({
              'volumne': volume,
            })}}));
                              """);
        print('---@ start talking $volume');
      } else {
        _controller?.evaluateJavascript(source: """
                                  window.dispatchEvent(new CustomEvent("endTalking", {}));
                              """);
        print('---end talking');
      }
    });

    widget.userRemoteMute?.listen((event) {
      var listUser = context.read<CustomerCallCubit>().state.listUserInRoom;
      if (listUser.contains(event?.uid)) {
        if (event?.isMute ?? false) {
          _controller?.evaluateJavascript(source: """
                                  window.dispatchEvent(new CustomEvent("endTalking", {}));
                              """);
        }
      }
    });
    // widget.streamTalking?.listen((event) {
    //   print('---data call $event');
    //   // if (event == isTalking) return;
    //   if (event ?? false) {
    //     _controller?.evaluateJavascript(source: """
    //                               window.dispatchEvent(new CustomEvent("startTalking", {detail: ${jsonEncode({
    //           'volumne': 0.8,
    //         })}}));
    //                           """);
    //     print('---data call start talking');
    //   } else {
    //     _controller?.evaluateJavascript(source: """
    //                               window.dispatchEvent(new CustomEvent("endTalking", {}));
    //                           """);
    //     print('---data call end talking');
    //   }
    //   // isTalking = event ?? false;
    // });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IdolCallViewCubit, String>(
      builder: (context, state) {
        if (state.isEmpty) {
          return const SizedBox.shrink();
        }
        InAppWebViewSettings initialSettings = _getInAppWebViewSettings();
        String path = _getInAppWebViewPath(state);
        return Stack(
          children: [
            Positioned.fill(
                child: BlocBuilder<ListenBlackgroundCallCubit, String?>(
              builder: (context, state) {
                return state != null && state != ""
                    ? CachedNetworkImage(
                        imageUrl: state,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Image.asset(
                          AssetPath().bgrSplash,
                          fit: BoxFit.cover,
                        ),
                        errorWidget: (context, url, error) => Image.asset(
                          AssetPath().bgrSplash,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Image.asset(
                        AssetPath().bgrSplash,
                        fit: BoxFit.cover,
                      );
              },
            )),
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  print('-----tap webview');
                },
                child: InAppWebView(
                  initialSettings: initialSettings,
                  initialUrlRequest: URLRequest(url: WebUri(path)),
                  // 'https://lapaz-bucket.s3.us-east-2.amazonaws.com/talent_3/index.html')),
                  onLoadStart: (controller, url) {
                    print('start webview');

                    print(url);
                  },
                  onWebViewCreated: (controller) {
                    _controller = controller;
                    context.read<CustomerCallCubit>().controller = controller;
                  },
                  onReceivedError: (controller, request, error) {
                    print('error webview');

                    print(error);
                  },
                  onReceivedServerTrustAuthRequest: (_, challenge) async {
                    return ServerTrustAuthResponse(
                        action: ServerTrustAuthResponseAction.PROCEED);
                  },
                  onConsoleMessage: (controller, consoleMessage) {},
                  onLoadStop: (controller, url) {
                    print('onLoadStop webview');
                    // Future.delayed(const Duration(seconds: 3), () {
                    //   _controller?.evaluateJavascript(source: """
                    //                     window.dispatchEvent(new CustomEvent("changeVrm", {detail: ${jsonEncode({
                    //         'idolName': 'Sena_Saotome_normal.vrm',
                    //       })}}));
                    //                 """);
                    // });
                    // Future.delayed(const Duration(seconds: 10), () {
                    //   _controller?.evaluateJavascript(source: """
                    //                     window.dispatchEvent(new CustomEvent("changeBvh", {detail: ${jsonEncode({
                    //         'idolBvh': 'VRMA_04',
                    //       })}}));
                    //                 """);
                    // });
                    print(url);
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() async{
    await _listen?.cancel();
    // ignore: deprecated_member_use
    await _controller?.clearCache();
    print('---dispose VRM clear cache DONE---');
    super.dispose();
  }

  InAppWebViewSettings _getInAppWebViewSettings() {
    if (Platform.isAndroid) {
      return InAppWebViewSettings(
        allowFileAccessFromFileURLs: true,
        supportZoom: false,
        transparentBackground: true,
        webViewAssetLoader: WebViewAssetLoader(
            domain: "my.custom.domain.com",
            httpAllowed: true,
            pathHandlers: [MyCustomPathHandler(path: '/test/')]),
      );
    } else if (Platform.isIOS) {
      return InAppWebViewSettings(
          allowFileAccessFromFileURLs: true,
          supportZoom: false,
          transparentBackground: true);
    }
    return InAppWebViewSettings(
        allowFileAccessFromFileURLs: true,
        supportZoom: false,
        transparentBackground: true);
  }

  String _getInAppWebViewPath(String state) {
    if (Platform.isAndroid) {
      return 'http://my.custom.domain.com/test$state/index.html';
    } else if (Platform.isIOS) {
      return 'file://${state}/index.html';
    }
    return '';
  }
}

class MyCustomPathHandler extends CustomPathHandler {
  MyCustomPathHandler({required super.path});

  @override
  Future<WebResourceResponse?> handle(String path) async {
    print("noooo ${path}");
    try {
      final data = await File('$path').readAsBytes();
      return WebResourceResponse(
        data: data.buffer.asUint8List(),
      );
    } catch (e) {
      print(e);
    }
    return WebResourceResponse(data: null);
  }
}

double normalizeValue({required int value}) {
  double normalizedValue;

  if (value <= 0) {
    normalizedValue = 0;
  } else if (value >= 150) {
    normalizedValue = 1;
  } else {
    normalizedValue = value / 150;
  }

  // Làm tròn đến số thập phân đầu tiên
  return double.parse(normalizedValue.toStringAsFixed(1));
}
