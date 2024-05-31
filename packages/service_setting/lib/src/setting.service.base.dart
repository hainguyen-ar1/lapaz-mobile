import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:service_base/service_base.dart';
import 'package:path_provider/path_provider.dart';

class SettingService extends BaseService {
  void getAllData() async {
    var appDocumentsDirectory = await getApplicationDocumentsDirectory();
    var path = appDocumentsDirectory.path;
    var url1 = Uri.http(host, '/getFile', {'q': '{http}'});

    // Await the http get response, then decode the json-formatted response.
    var response1 = await http.get(url1).timeout(const Duration(seconds: 1));
    if (response1.statusCode == 200) {
      final json = jsonDecode(response1.body);
      if (json is List) {
        for (var element in json) {
          var url = Uri.parse(element['link']);
          var response2 = await http.get(url).timeout(const Duration(seconds: 1));
          var file = File('$path/${element['name']}');
          await file.writeAsBytes(response2.bodyBytes);
        }
      }
      print(json);
    } else {}
  }
}
