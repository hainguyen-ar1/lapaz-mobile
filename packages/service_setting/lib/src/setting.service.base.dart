import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:models/response/setting.file.response.dart';
import 'package:service_base/service_base.dart';
import 'package:path_provider/path_provider.dart';

class SettingService extends BaseService {
  Future<SettingFileResponse?> getAllData(
      Map<String, String> headerToken, bool isFirstTime) async {
    var res = get<SettingFileResponse>(
        route: 'tablet/vrms/download?is_first_time=${isFirstTime ? 1 : 0})',
        headers: headerToken,
        onConvert: (json) {
          return SettingFileResponse.fromJson(json ?? {});
        });
    return res;

    // var url1 = Uri.http(host, '/getFil
    //e', {'q': '{http}'});
    // var response1 = await http.get(url1).timeout(const Duration(seconds: 1));
    // if (response1.statusCode == 200) {
    //   final json = jsonDecode(response1.body);
    //   if (json is List) {
    //     for (var element in json) {
    //       var url = Uri.parse(element['link']);
    //       var response2 = await http.get(url).timeout(const Duration(seconds: 1));
    //       var file = File('$path/${element['name']}');
    //       await file.writeAsBytes(response2.bodyBytes);
    //     }
    //   }
    //   print(json);
    // } else {}
    // Await the http get response, then decode the json-formatted response.
  }

  Future<List<int>> downloadFile(String path) async {
    return await downloadFile(path);
  }
}
