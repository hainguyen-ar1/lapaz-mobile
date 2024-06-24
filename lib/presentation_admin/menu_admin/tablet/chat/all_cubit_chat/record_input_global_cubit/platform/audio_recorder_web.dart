import 'dart:js_interop';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:record/record.dart';
import 'package:web/web.dart' as web;

mixin AudioRecorderMixin {
  Future<void> recordFile(AudioRecorder recorder, RecordConfig config) {
    return recorder.start(config, path: '');
  }

  // Future<void> recordStream(AudioRecorder recorder, RecordConfig config) async {
  //   final bytes = <int>[];
  //   final stream = await recorder.startStream(config);

  //   stream.listen(
  //     (data) => bytes.addAll(data),
  //     onDone: () => downloadWebData(
  //       web.URL.createObjectURL(
  //         web.Blob(<JSUint8Array>[Uint8List.fromList(bytes).toJS].toJS),
  //       ),
  //     ),
  //   );
  // }

  void downloadWebData(
      {required String path,
      required Function(Uint8List, String) onSucess}) async {
    // Simple download code for web testing
    var data = await downloadFileAsUint8List(path);
    print(data);

    var unique = genUid(length: 5);
    var fileName =
        'lapaz_${unique}_${DateTime.now().millisecondsSinceEpoch}.m4a';
    onSucess(data, fileName);
    // sendAudioFile(fileBytes: data, fileName: fileName);
    // final anchor = web.document.createElement('a') as web.HTMLAnchorElement
    //   ..href = path
    //   ..style.display = 'none'
    //   ..download = fileName;
    // web.document.body!.appendChild(anchor);
    // anchor.click();
    // web.document.body!.removeChild(anchor);
  }

  Future<Uint8List> downloadFileAsUint8List(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception('Failed to load file');
    }
  }

  sendAudioFile(
      {required Uint8List fileBytes, required String fileName}) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse(
          'http://192.168.181.98:3000/api/v1/admin/chat_rooms/2/messages/send_message'), // Thay đổi URL của API
    );
    var headerToken = {
      "Token":
          "eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE3ODE5NTIxODZ9.71NDLi6nmBYD04yZxz6FsQqwAhjsd2Rhd7t3-vVTzJ4",
      "Accept": "*/*",
    };
    request.fields["chat_room_id"] = '2';
    request.fields["message_type"] = 'voice';

    request.headers.addAll(headerToken);
    request.files.add(http.MultipartFile.fromBytes(
      'file[]', // Tên của field trong API
      fileBytes,
      filename: fileName,
      contentType: MediaType.parse('audio/m4a'),
    ));

    final response = await request.send();
    if (response.statusCode == 200) {
      print('File uploaded successfully');
      var res = await response.stream.bytesToString();
      print(res);
    } else {
      print('Failed to upload file');
    }
  }
}
