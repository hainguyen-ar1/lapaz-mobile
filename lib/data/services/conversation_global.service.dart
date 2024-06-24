import 'dart:typed_data';

import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/admin/send_voice.res.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/services/base_services.dart';

class ConversationGlobalService extends BaseService {
  Future<WrapResponse<GetConversationRes>> getConversation(
      {required String roomId, required int page}) async {
    try {
      var res = await get(
        route: '${buildType.name}/chat_rooms/$roomId/messages',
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

  Future<WrapResponse<SimpResponse>> sendTextMessage(
      {required String content, required int roomId}) async {
    try {
      var req = {"content": content, "message_type": "text"};
      var res = await postWithBody(
        api: '${buildType.name}/chat_rooms/$roomId/messages/send_message',
        body: req,
        onConvert: (p0) => SimpResponse.fromMap(p0 ?? {}),
      );
      return WrapResponse(
        statusResponse: isSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.sendTextMessageErr),
        response: res ?? SimpResponse(),
      );
    } catch (e) {
      return WrapResponse(
        statusResponse: StatusError(content: e.toString()),
        response: SimpResponse(),
      );
    }
  }

  Future<WrapResponse<SendVoidRes>> sendVoiceMessage(
      {required Uint8List recordData,
      required String fileName,
      required int roomId}) async {
    try {
      var req = {
        "chat_room_id": '$roomId',
        "message_type": MessageType.voice.name
      };
      var res = await sendAudioFile(
        fileBytes: recordData,
        fileName: fileName,
        params: req,
        path: '${buildType.name}/chat_rooms/$roomId/messages/send_message',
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

  // Future<WrapResponse<SimpResponse>> sendVoiceMessage(
  //     {required File file, required int roomId}) async {
  //   try {
  //     var req = {
  //       "chat_room_id": '$roomId',
  //       "content": '',
  //       "message_type": MessageType.voice.name
  //     };
  //     var res =
  //         await sendFileToServer('tablet/messages/send_message', file, req);
  //     return WrapResponse(
  //       statusResponse: res
  //           ? StatusSucess()
  //           : StatusError(content: MyError.sendVoiceMessageErr),
  //       response: SimpResponse(),
  //     );
  //   } catch (e) {
  //     return WrapResponse(
  //       statusResponse: StatusError(content: e.toString()),
  //       response: SimpResponse(),
  //     );
  //   }
  // }
}
