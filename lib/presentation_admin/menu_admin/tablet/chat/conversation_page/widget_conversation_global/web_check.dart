import 'dart:html' as html;

import 'package:permission_handler/permission_handler.dart';

void checkMicrophonePermissionAndCallFunction(
    {required Function hasPermission, required Function(String) noPermission}) {
  html.window.navigator.mediaDevices
      ?.getUserMedia({'audio': true}).then((stream) {
    hasPermission();
  }).catchError((e) async {
    print('Quyền micro bị từ chối: $e');
    noPermission(e.toString());
    await [Permission.microphone, Permission.camera].request();
  });
}
