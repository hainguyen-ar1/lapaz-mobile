import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
// ignore: avoid_web_libraries_in_flutter
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
// import 'package:lapaz/data/const/web_storage.dart';
import 'package:lapaz/data/model/error/error.exception.dart';
import 'package:lapaz/data/const/storage.dart'
    if (dart.library.html) 'package:lapaz/data/const/web_storage.dart'
    if (dart.library.io) 'package:lapaz/data/const/storage.dart' as storage;

class BaseService {
  Future<T?> get<T>(
      {required String route,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers}) async {
    var client = http.Client();
    print("url get: $host/$route");
    print("headers get: $headers");
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      // "Token": ,
      "Content-Type": "application/json",
      "Accept": "*/*",
    };
    try {
      var response = await client
          .get(Uri.parse('$host/$route'), headers: headers ?? headerToken)
          .timeout(const Duration(seconds: 5));
      if (onConvert == null) return response.statusCode as T;
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService get  $route :$e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> post<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeout,
      required Map<String, dynamic> body}) async {
    var client = http.Client();
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      // "Token": ,
      "Content-Type": "application/json",
      "Accept": "*/*",
    };
    try {
      print("url post: $host/$api");
      print("request: $body");
      var response = await client
          .post(Uri.parse('$host/$api'),
              body: body, headers: headers ?? headerToken)
          .timeout(Duration(seconds: timeout ?? 5));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> postWithBody<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeOut,
      required Map<String, dynamic> body}) async {
    var client = http.Client();
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      'Content-Type': 'application/json',
      // "Host": "api.lapaz.vn",
      // "Content-Length": "100",
      // "Cookie":
      //     '_lapaz_session=WBzCCnPA7u5hFP3FDTYDXt1LnPXz598bUggfDDeLbmwbWgD46WOZDGsU6U8CFNYvA5F3drzOZCiorAdMdUsjEQXQOb6hSeRDupY2EPS4ERUNXRqrMMD1edZhhvuKJDnFwkL%2Fko8vjVj6XNcAWE1pUfUunRWYZB2SRnvcdUy%2Fgby6fxwejmI%3D--aUuRjcKZ%2BFxTCMbj--%2B3RSMpFMnLdP4gmfE6MYTQ%3D%3D; _session_id=D6oFUlpE15wNkDw4VIZ0tx6mfGk9WZx1MOl%2FbkQgNQU1xytFIgpc6YgIdjIW65Q2GpgHyZ6Z3bNUQnx9rv1GnyfJZgw%2BNBFDEQ8Rbvn64J2D%2B8U1IryH3kG7di12FSnw228mfRCmrLXL96TVVDLqTQ70%2Bbp2W2gC8Yy7JMwyIGuT1fs%3D--hopFRSbYfIykv7Pa--qlRbBVfTUAfoX4j24OObdg%3D%3D',
      "Accept": "*/*",
    };
    try {
      var bodyConvert = json.encode(body);
      print("bodyConvert: $bodyConvert");
      var response = await client.post(Uri.parse('$host/$api'),
          body: bodyConvert, headers: headers ?? headerToken);
      // .timeout(Duration(seconds: timeOut ?? 5));

      print("response: ${response.statusCode}");
      print("response: ${response.body}");
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      throw ErrorException(e.toString());
    } finally {
      client.close();
    }
  }

  Future<T?> postBodyString<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeOut,
      required Map body}) async {
    var client = http.Client();
    if (headers == null) {
      headers = {'Content-Type': 'application/json', 'Accept': '*/*'};
    } else {
      headers['Content-Type'] = 'application/json';
      headers['Accept'] = '*/*';
    }
    print('$host/$api');
    try {
      print("reqBody: ${json.encode(body)}");
      var response = await client.post(Uri.parse('$host/$api'),
          body: json.encode(body), headers: headers);
      // .timeout(Duration(seconds: timeOut ?? 5))
      print("response: ${response.statusCode}");
      print("response: ${response.body}");
      if (response.statusCode >= 300) {
        throw ErrorException(response.body);
      }
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      throw ErrorException(e.toString());
    } finally {
      client.close();
    }
  }

  Future<T?> put<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      required Map body}) async {
    var client = http.Client();
    try {
      var headerToken = {
        "Token": (buildType == TypeUserLogin.tablet)
            ? PrefUtil.getToken() ?? ''
            : storage.getToken() ?? '',
        "Accept": "*/*",
        "content-type": "application/json",
      };
      print("url get: $host/$api");
      print("body: $body");
      var response = await client
          .put(Uri.parse('$host/$api'),
              body: json.encode(body), headers: headers ?? headerToken)
          .timeout(Duration(seconds: 15));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> patch<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      required Map body}) async {
    var client = http.Client();
    try {
      var headerToken = {
        "Token": (buildType == TypeUserLogin.tablet)
            ? PrefUtil.getToken() ?? ''
            : storage.getToken() ?? '',
        "Accept": "*/*",
        "content-type": "application/json",
      };
      print("url get: $host/$api");
      print("body: $body");
      var response = await client
          .patch(Uri.parse('$host/$api'),
              body: json.encode(body), headers: headers ?? headerToken)
          .timeout(Duration(seconds: 15));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> upFileProfile<T>({
    required File file,
    required String path,
    int? timeOut,
    Map<String, String>? headers,
    T Function(Map<String, dynamic>?)? onConvert,
  }) async {
    try {
      var url = '$host/$path';
      var request = http.MultipartRequest(
        'PATCH',
        Uri.parse(url),
      );
      request.headers.addAll(headers ?? {});
      var data = await http.MultipartFile.fromPath(
        'image',
        file.path,
      ).timeout(Duration(seconds: 5));
      request.files.add(data);
      var response =
          await request.send().timeout(Duration(seconds: timeOut ?? 5));
      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        print('Response body: $responseBody');
        if (onConvert == null) {
          return true as T;
        }
        var decodedResponse = jsonDecode(responseBody) as Map<String, dynamic>;
        return onConvert(decodedResponse);
      } else {
        // print('Upload failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('BaseService post $e');
    }
    return null;
  }

  Future<T?> delete<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      Map? body}) async {
    var client = http.Client();
    try {
      print("url delete: $host/$api");
      var headerToken = {
        "Token": (buildType == TypeUserLogin.tablet)
            ? PrefUtil.getToken() ?? ''
            : storage.getToken() ?? '',
        'Content-Type': 'application/json',
        "Accept": "*/*",
        "Access-Control-Allow-Origin": "*",
      };
      var response = await client
          .delete(Uri.parse('$host/$api'),
              body: body, headers: headers ?? headerToken)
          .timeout(const Duration(seconds: 50));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService delete $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<void> getByteFromLink({
    required String route,
    required Function(List<int> data) callBack,
  }) async {
    var httpClient = http.Client();
    var request = http.Request('GET', Uri.parse(route));
    var response = httpClient.send(request).timeout(Duration(seconds: 5));

    List<List<int>> chunks = [];
    int downloaded = 0;

    response.asStream().listen((http.StreamedResponse r) {
      r.stream.listen((List<int> chunk) {
        // Display percentage of completion
        print('downloadPercentage1: ${downloaded / r.contentLength! * 100}');

        chunks.add(chunk);
        downloaded += chunk.length;
      }, onDone: () async {
        // Display percentage of completion
        print('downloadPercentage2: ${downloaded / r.contentLength! * 100}');

        // Save the file
        final Uint8List bytes = Uint8List(r.contentLength!);
        int offset = 0;
        for (List<int> chunk in chunks) {
          bytes.setRange(offset, offset + chunk.length, chunk);
          offset += chunk.length;
        }
        callBack(bytes);
        return;
      });
    });
  }

  Future<void> getByte({
    required String route,
    required Function(List<int> data) callBack,
  }) async {
    var httpClient = http.Client();
    var request = http.Request('GET', Uri.parse('$host/$route'));
    var response = httpClient.send(request);

    List<List<int>> chunks = [];
    int downloaded = 0;

    response.asStream().listen((http.StreamedResponse r) {
      r.stream.listen((List<int> chunk) {
        // Display percentage of completion
        print('downloadPercentage3: ${downloaded / r.contentLength! * 100}');

        chunks.add(chunk);
        downloaded += chunk.length;
      }, onDone: () async {
        // Display percentage of completion
        print('downloadPercentage4: ${downloaded / r.contentLength! * 100}');

        // Save the file
        final Uint8List bytes = Uint8List(r.contentLength!);
        int offset = 0;
        for (List<int> chunk in chunks) {
          bytes.setRange(offset, offset + chunk.length, chunk);
          offset += chunk.length;
        }
        callBack(bytes);
        return;
      });
    });
  }

  Future<T?> sendAudioFile<T>(
      {required Uint8List fileBytes,
      required String fileName,
      required Map<String, String> params,
      T Function(Map<String, dynamic>?)? onConvert,
      required String path}) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$host/$path'),
    );
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      "Content-Type": "application/json",
      "Accept": "*/*",
    };
    request.fields.addAll(params);
    // request.fields["chat_room_id"] = '2';
    // request.fields["message_type"] = 'voice';

    request.headers.addAll(headerToken);
    request.files.add(http.MultipartFile.fromBytes(
      'file[]', // Tên của field trong API
      fileBytes,
      filename: fileName,
      // contentType: MediaType.parse('audio/m4a'),
    ));
    try {
      final response = await request.send();
      var res = await response.stream.bytesToString();
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse = jsonDecode(res) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print(e);
    }
    return null;

    // if (response.statusCode == 200) {
    //   print('File uploaded successfully');
    //   var res = await response.stream.bytesToString();
    //   print(res);
    //   return true;
    // } else {
    //   print('Failed to upload file');
    //   return false;
    // }
  }

  Future<bool> sendFileToServer(
      String path, File file, Map<String, String> data) async {
    var uri = Uri.parse('$host/$path');
    late MediaType mediatype;
    if (file.path.contains('.m4a') || file.path.contains('.mp3')) {
      mediatype = MediaType('audio', file.path.split('.').last);
    } else if (file.path.contains('.jepg') ||
        file.path.contains('.png') ||
        file.path.contains('.jpg')) {
      mediatype = MediaType('image', file.path.split('.').last);
    } else if (file.path.contains('.mp4') ||
        file.path.contains('.png') ||
        file.path.contains('.jpg')) {
      mediatype = MediaType('video', file.path.split('.').last);
    } else {
      mediatype = MediaType('application', 'x-tar');
    }
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      "Content-Type": "application/json",
      "Accept": "*/*",
    };

    var request = http.MultipartRequest('POST', uri)
      ..fields.addAll(data)
      ..files.add(await http.MultipartFile.fromPath('file[]', file.path,
          contentType: mediatype));
    request.headers.addAll(headerToken);
    var response = await request.send();
    if (response.statusCode == 200) return true;
    return false;
  }

  Future<T?> sendFileToServerV2<T>({
    required String path,
    required File file,
    required Map<String, String> data,
    T Function(Map<String, dynamic>?)? onConvert,
  }) async {
    var uri = Uri.parse('$host/$path');
    late MediaType mediatype;
    if (file.path.contains('.m4a') || file.path.contains('.mp3')) {
      mediatype = MediaType('audio', file.path.split('.').last);
    } else if (file.path.contains('.jepg') ||
        file.path.contains('.png') ||
        file.path.contains('.jpg')) {
      mediatype = MediaType('image', file.path.split('.').last);
    } else if (file.path.contains('.mp4') ||
        file.path.contains('.png') ||
        file.path.contains('.jpg')) {
      mediatype = MediaType('video', file.path.split('.').last);
    } else {
      mediatype = MediaType('application', 'x-tar');
    }
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      "Content-Type": "application/json",
      "Accept": "*/*",
    };

    var request = http.MultipartRequest('POST', uri)
      ..fields.addAll(data)
      ..files.add(await http.MultipartFile.fromPath('file[]', file.path,
          contentType: mediatype));
    request.headers.addAll(headerToken);
    try {
      final response = await request.send();
      var res = await response.stream.bytesToString();
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse = jsonDecode(res) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print(e);
    }
    return null;
    // var response = await request.send();
    // if (response.statusCode == 200) return true;
    // return false;
  }

  Future<bool> sendMultiImageFileToServer(
      String path, List<String> file, Map<String, String> data) async {
    var uri = Uri.parse('$host/$path');
    late MediaType mediatype;
    mediatype = MediaType('application', 'x-tar');

    var request = http.MultipartRequest('POST', uri)..fields.addAll(data);
    for (var element in file) {
      http.MultipartFile multi = await http.MultipartFile.fromPath(
          'files', element,
          contentType: mediatype);
      request.files.add(multi);
    }

    var response = await request.send();
    if (response.statusCode == 200) return true;
    return false;
  }

  Future<T?> getOriginal<T>(
      {required String route,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers}) async {
    var client = http.Client();
    print("url get: $host/$route");
    print("headers get: $headers");
    try {
      var response = await client
          .get(Uri.parse('$host/$route'), headers: headers)
          .timeout(Duration(seconds: 5));
      if (onConvert == null) return response.statusCode as T;
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService getOriginal $route: $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> postOriginal<T>(
      {required String api,
      T Function(Map<String, dynamic>?)? onConvert,
      Map<String, String>? headers,
      int? timeout,
      required Map<String, dynamic> body}) async {
    var client = http.Client();
    var headerToken = {"Token": ''};
    // var headerToken = {"Token": PrefUtil.getToken() ?? ''};
    try {
      print("url post: $host/$api");
      print("request: $body");
      var response = await client
          .post(Uri.parse('$host/$api'),
              body: body, headers: headers ?? headerToken)
          .timeout(Duration(seconds: timeout ?? 5));
      print("response: ${response.statusCode}");
      print("response: ${response.body}");

      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print('BaseService post $e');
    } finally {
      client.close();
    }
    return null;
  }

  Future<T?> upMultiFile<T>({
    required List<File> listFile,
    required String path,
    int? timeOut,
    Map<String, String>? headers,
    T Function(Map<String, dynamic>?)? onConvert,
  }) async {
    var headerToken = {
      "Token": PrefUtil.getToken() ?? '',
      "Content-Type": "multipart/form-data",
      "Accept": "*/*",
    };
    try {
      var url = '$host/$path';
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(url),
      );
      request.headers.addAll(headers ?? headerToken);
      for (var element in listFile) {
        var data = await http.MultipartFile.fromPath(
          'images[]',
          element.path,
        ).timeout(Duration(seconds: 10));
        request.files.add(data);
      }
      var response =
          await request.send().timeout(Duration(seconds: timeOut ?? 10));
      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        print('Response body: $responseBody');
        if (onConvert == null) {
          return true as T;
        }
        var decodedResponse = jsonDecode(responseBody) as Map<String, dynamic>;
        return onConvert(decodedResponse);
      } else {
        // print('Upload failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('BaseService post $e');
    }
    return null;
  }

  Future<T?> sendVrmFileWed<T>(
      {required Uint8List fileBytesVrm,
      required String fileNameVrm,
      required Uint8List fileBytesImage,
      required String fileNameImage,
      T Function(Map<String, dynamic>?)? onConvert,
      required String path}) async {
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      "Content-Type": "multipart/form-data",
      "Accept": "*/*",
    };
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$host/$path'),
    )..headers.addAll(headerToken);
    request.files.add(http.MultipartFile.fromBytes('file', fileBytesVrm,
        filename: fileNameVrm));
    request.files.add(http.MultipartFile.fromBytes(
      'image',
      fileBytesImage,
      filename: fileNameImage,
      contentType: MediaType('image', fileNameImage.split('.').last),
    ));
    try {
      final response =
          await request.send().timeout(const Duration(seconds: 120));
      print("response: ${response.statusCode}");
      var res = await response.stream.bytesToString();
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse = jsonDecode(res) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<T?> sendFileFromWeb<T>(
      {required Uint8List fileBytes,
      required String fileName,
      required Map<String, String> body,
      T Function(Map<String, dynamic>?)? onConvert,
      final MediaType? contentType,
      required String path}) async {
    var headerToken = {
      "Token": (buildType == TypeUserLogin.tablet)
          ? PrefUtil.getToken() ?? ''
          : storage.getToken() ?? '',
      "Content-Type": "multipart/form-data",
      "Accept": "*/*",
    };
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$host/$path'),
    )..headers.addAll(headerToken);
    request.files.add(http.MultipartFile.fromBytes('file', fileBytes,
        filename: fileName, contentType: contentType));
    request.fields.addAll(body);
    try {
      final response =
          await request.send().timeout(const Duration(seconds: 120));
      print("response: ${response.statusCode}");
      var res = await response.stream.bytesToString();
      if (onConvert == null) {
        return (response.statusCode >= 200 && response.statusCode < 300) as T;
      }
      var decodedResponse = jsonDecode(res) as Map<String, dynamic>;
      return onConvert(decodedResponse);
    } catch (e) {
      print(e);
    }
    return null;
  }
}
