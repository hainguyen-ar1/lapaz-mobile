// import 'dart:html' as html;

import 'package:permission_handler/permission_handler.dart';

void checkMicrophonePermissionAndCallFunction(
    {required Function hasPermission, required Function(String) noPermission}) {
  // html.window.navigator.mediaDevices
  //     ?.getUserMedia({'audio': true}).then((stream) {
  //   hasPermission();
  // }).catchError((e) async {
  //   print('Quyền micro bị từ chối: $e');
  //   noPermission(e.toString());
  //   await [Permission.microphone, Permission.camera].request();
  // });
}

void stopMicrophoneAndCamera() {
  // html.window.navigator.getUserMedia(audio: true, video: true).then((stream) {
  //   stream.getTracks().forEach((track) {
  //     track.stop();
  //   });
  // }).catchError((err) {
  //   print("Error: $err");
  // });
}

void setTitleWeb({required String title}) {
  // html.document.title = title;
}
