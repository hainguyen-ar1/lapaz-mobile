import 'dart:io';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

import 'idol_view_cubit.dart';

class IdolVrmCallView extends StatefulWidget {
  final Stream<bool?>? streamTalking;
  const IdolVrmCallView({super.key, this.streamTalking});

  @override
  State<IdolVrmCallView> createState() => _IdolVrmCallViewState();
}

class _IdolVrmCallViewState extends State<IdolVrmCallView> {
  late InAppWebViewController? _controller;
  @override
  void initState() {
    super.initState();
    _controller = context.read<CustomerCallCubit>().controller;
    var roomId = context.read<CustomerCallCubit>().state.channelName;
    context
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
    widget.streamTalking?.listen((event) {
      print('data call $event');
      if (event ?? false) {
        _controller?.evaluateJavascript(source: """
                                  window.dispatchEvent(new CustomEvent("startTalking", {}));
                              """);
      } else {
        _controller?.evaluateJavascript(source: """
                                  window.dispatchEvent(new CustomEvent("endTalking", {}));
                              """);
      }
    });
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
        return GestureDetector(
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
        );
      },
    );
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
