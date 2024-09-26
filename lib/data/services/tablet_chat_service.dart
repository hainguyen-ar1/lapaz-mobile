import 'dart:io';

import 'package:flutter/services.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/admin/send_text.res.dart';
import 'package:lapaz/data/model/admin/send_voice.res.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/services/base_services.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../model/base/simp.res.dart';

class TabletChatService extends BaseService {
  Future<WrapResponse<GetConversationRes>> getConversation(
      {required int page}) async {
    try {
      var res = await get(
        route: 'tablet/messages',
        // route: 'tablet/messages?page=$page',
        onConvert: (p0) => GetConversationRes.fromJson(p0 ?? {}),
      );
      return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getConversationErr),
        response: res ?? GetConversationRes(),
      );
    } catch (e) {
      return WrapResponse(
        statusResponse: StatusError(content: e.toString()),
        response: GetConversationRes(),
      );
    }
  }

  Future<String> dowloadAudio(
      {required String url, required String filename}) async {
    final response = await http.get(Uri.parse(url));
    final dir = await getTemporaryDirectory();
    final file = File(path.join(dir.path, filename));
    await file.writeAsBytes(response.bodyBytes);
    if (response.statusCode == 200) {}
    return file.path;
  }

  Future<WrapResponse<SendTextRes>> sendTextMessage(
      {required String content, required int roomId}) async {
    try {
      var req = {
        "chat_room_id": roomId,
        "content": content,
        "message_type": "text"
      };
      var res = await postWithBody(
        api: 'tablet/messages/send_message',
        body: req,
        onConvert: (p0) => SendTextRes.fromJson(p0 ?? {}),
      );
      return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.sendTextMessageErr),
        response: res ?? SendTextRes(),
      );
    } catch (e) {
      return WrapResponse(
        statusResponse: StatusError(content: e.toString()),
        response: SendTextRes(),
      );
    }
  }

  Future<WrapResponse<SendVoidRes>> sendVoiceMessage(
      {required File file, required int roomId}) async {
    try {
      var req = {
        "chat_room_id": '$roomId',
        "content": '',
        "message_type": MessageType.voice.name
      };

      var res = await sendFileToServerV2(
        path: 'tablet/messages/send_message',
        file: file,
        data: req,
        onConvert: (p0) => SendVoidRes.fromJson(p0 ?? {}),
      );
      return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: MyError.sendVoiceMessageErr),
        response: SendVoidRes(),
      );
    } catch (e) {
      return WrapResponse(
        statusResponse: StatusError(content: e.toString()),
        response: SendVoidRes(),
      );
    }
  }

  Future<WrapResponse<SendVoidRes>> sendVoiceMessageUint8(
      {required Uint8List recordData,
      required String fileName,
      required int roomId}) async {
    try {
      var req = {
        "chat_room_id": '$roomId',
        "content": '',
        "message_type": MessageType.voice.name
      };
      var res = await sendAudioFile(
        fileBytes: recordData,
        fileName: fileName,
        params: req,
        path: 'tablet/messages/send_message',
        onConvert: (p0) => SendVoidRes.fromJson(p0 ?? {}),
      );
      return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: MyError.sendVoiceMessageErr),
        response: res ?? SendVoidRes(),
      );
    } catch (e) {
      return WrapResponse(
        statusResponse: StatusError(content: e.toString()),
        response: SendVoidRes(),
      );
    }
  }

  Future<bool> cleanMessage() async {
    try {
      var res = await postWithBody(
        api: 'tablet/messages/clear_message',
        body: {},
        onConvert: (p0) => SimpRes.fromJson(p0 ?? {}),
      );
      if (res?.status == StatusRes.success) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  cleanTable() async {
    try {
      await postWithBody(
        api: 'tablet/ready_new_customer',
        body: {},
        onConvert: (p0) {
          print("Data: $p0");
        },
      );
    } catch (e) {
      print("Error: $e");
    }
  }
}
