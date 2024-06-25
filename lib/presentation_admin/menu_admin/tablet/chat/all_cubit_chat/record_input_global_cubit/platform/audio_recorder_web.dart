import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:lapaz/const/helper/helper.dart';
import 'package:record/record.dart';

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
    // print(data);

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
}
