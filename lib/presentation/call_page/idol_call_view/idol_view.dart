import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path_provider/path_provider.dart';

import 'idol_view_cubit.dart';

class IdolCallView extends StatefulWidget {
  IdolCallView({super.key});

  @override
  State<IdolCallView> createState() => _IdolCallViewState();
}

class _IdolCallViewState extends State<IdolCallView> {
  @override
  void initState() {
    super.initState();
  }

  InAppWebViewController? _controller;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IdolCallViewCubit, String>(
      builder: (context, state) {
        if (state.isEmpty) {
          return const SizedBox.shrink();
        }
        return InAppWebView(
          initialSettings: InAppWebViewSettings(
              allowFileAccessFromFileURLs: true,
              supportZoom: false,
              transparentBackground: true

              //           webViewAssetLoader: WebViewAssetLoader(
              // domain: "my.custom.domain.com",
              // pathHandlers: [ResourcesPathHandler(path: 'file://$path/')])
              ),
          initialUrlRequest:
              URLRequest(url: WebUri('file://${state}/index.html')),
          onLoadStart: (controller, url) {
            print('start webview');

            print(url);
          },
          onWebViewCreated: (controller) {
            _controller = controller;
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
            Future.delayed(Duration(seconds: 3), () {
              _controller?.evaluateJavascript(source: """
                                window.dispatchEvent(new CustomEvent("changeVrm", {detail: ${jsonEncode({
                    'idolName': 'Sena_Saotome_normal.vrm',
                  })}}));
                            """);
            });
            Future.delayed(Duration(seconds: 6), () {
              _controller?.evaluateJavascript(source: """
                                window.dispatchEvent(new CustomEvent("changeBvh", {detail: ${jsonEncode({
                    'idolBvh': 'VRMA_04',
                  })}}));
                            """);
            });
            print(url);
          },
        );
      },
    );
  }
}
