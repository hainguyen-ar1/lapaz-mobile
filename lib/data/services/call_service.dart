import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/call/join_call.res.dart';
import 'package:lapaz/data/model/call/start_call.res.dart';
import 'package:lapaz/data/model/call/user_mute.dart';
import 'package:lapaz/data/model/idol/get.motion.idol.dart';
import 'package:lapaz/data/model/idol/motion.idol.model.dart';
import 'package:lapaz/data/services/base_services.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rxdart/rxdart.dart';

class CallService extends BaseService {
  late RtcEngine _engine;
  BehaviorSubject<int?> userLocalUid = BehaviorSubject<int?>();
  BehaviorSubject<int?> userRemoteUid = BehaviorSubject<int?>();
  BehaviorSubject<int?> userLeave = BehaviorSubject<int?>();
  BehaviorSubject<int?> volumePartnerTalking = BehaviorSubject<int?>();
  BehaviorSubject<bool?> userRemoteIsTalking = BehaviorSubject<bool?>();
  BehaviorSubject<MicUserUid?> userRemoteMute = BehaviorSubject<MicUserUid?>();

  RtcEngine get engine => _engine;
  Future<void> connectToAgora(
      {required String token,
      required String channelName,
      required Function(bool) onSuccess}) async {
    await initAgora();
    ChannelMediaOptions options = const ChannelMediaOptions(
      clientRoleType: ClientRoleType.clientRoleBroadcaster,
      channelProfile: ChannelProfileType.channelProfileCommunication,
    );
    print('-----joind call: $token và $channelName');
    try {
      await _engine.joinChannel(
        // token: "",
        token: token,
        // channelId: "12",
        channelId: channelName,
        uid: 0,
        // uid: buildType.index + 1,
        // uid: 3,
        options: const ChannelMediaOptions(),
      );
      onSuccess(true);
    } catch (e) {
      print("Loi o day: $e");
      onSuccess(false);
      _engine.leaveChannel();
    }
  }

  void initEgine() {
    _engine = createAgoraRtcEngine();
  }

  Future<void> initAgora() async {
    await [Permission.microphone, Permission.camera].request();
    //create the engine
    _engine = createAgoraRtcEngine();
    await _engine.initialize(const RtcEngineContext(
      appId: appIdAgora,
      // appId: 'dde173f80f0e423b982456dbb05fcb9d',
      channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
    ));

    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onError: (ErrorCodeType err, String msg) {
          print('---[onError] err: $err, msg: $msg');
        },
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          print('----connection.localUid: ${connection.localUid}');
          userLocalUid.add(connection.localUid);
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          print('---userJoin $remoteUid');
          userRemoteUid.add(remoteUid);
        },
        onUserOffline: (RtcConnection connection, int remoteUid,
            UserOfflineReasonType reason) {
          print('---onUserOffline: $remoteUid');
          userLeave.add(remoteUid);
          // userRemoteUid.add(null);

          // endCallAgora();
        },
        onLeaveChannel: (connection, stats) {
          // userJoinRoom.add(null);

          print('---onLeaveChannel: ${connection.localUid}');
        },
        onTokenPrivilegeWillExpire: (RtcConnection connection, String token) {},
        onUserMuteAudio: (connection, remoteUid, muted) {
          print('---onUserMuteAudio: $remoteUid - $muted');
          userRemoteMute.add(MicUserUid(uid: remoteUid, isMute: muted));
        },
        onAudioVolumeIndication:
            (connection, speakers, speakerNumber, totalVolume) {
          for (var element in speakers) {
            // print('---speaker: ${element.uid} - ${element.volume}');
            if (element.uid != 0) {
              volumePartnerTalking.add(element.volume);
            }
          }
        },
      ),
    );
    await _engine.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
    await _engine.enableVideo();
    await _engine.enableAudioVolumeIndication(
        interval: 100, smooth: 3, reportVad: true);
    await _engine.startPreview();
  }

  endCallAgora() async {
    await _engine.leaveChannel();
    await _engine.release();
    stopMicrophoneAndCamera();
    // userRemoteUid.add(null);
    // userJoinRoom.add(null);
  }

  Future<void> muteVoice() async {
    await _engine.muteLocalAudioStream(true);
  }

  Future<void> unMuteVoice() async {
    await _engine.muteLocalAudioStream(false);
  }

  Future<void> offCamera() async {
    await _engine.enableLocalVideo(false);
  }

  Future<void> onCamera() async {
    await _engine.enableLocalVideo(true);
  }

  Future<bool> checkMute() async {
    try {
      var audioDevice = _engine.getAudioDeviceManager();
      return await audioDevice.getPlaybackDeviceMute();
    } catch (e) {
      print("Loi: $e");
      return false;
    }
  }

  Future<WrapResponse<StartCallRes>> startCall() async {
    var res = await postWithBody(
      api: '${buildType.name}/calls/start',
      body: {},
      onConvert: (p0) => StartCallRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
      statusResponse: isSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.startCallFailure),
      response: res ?? StartCallRes(),
    );
  }

  Future<WrapResponse<JoinCallRes>> joinCall({required String tabletId}) async {
    // await Future.delayed(const Duration(seconds: 1));
    // return WrapResponse(
    //   statusResponse: isSuccess(status: StatusRes.success.text)
    //       ? StatusSucess()
    //       : StatusError(content: MyError.joinCallFailure),
    //   response: JoinCallRes(
    //       data: DataJoinCall(agoraToken: 'token_agora', channelName: 5)),
    // );
    var res = await postWithBody(
      api: '${buildType.name}/calls/$tabletId/join',
      body: {},
      onConvert: (p0) => JoinCallRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
      statusResponse: isSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.joinCallFailure),
      response: res ?? JoinCallRes(),
    );
  }

  Future<WrapResponse<JoinCallRes>> tabletJoinCall(
      {required String roomId}) async {
    var res = await postWithBody(
      api: '${buildType.name}/calls/$roomId/join',
      body: {},
      onConvert: (p0) => JoinCallRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
      statusResponse: isSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.joinCallFailure),
      response: res ?? JoinCallRes(),
    );
  }

  Future<WrapResponse<SimpResponse>> endCall(
      {required String channelName}) async {
    // await Future.delayed(const Duration(seconds: 1));
    // return WrapResponse(
    //   statusResponse: isSuccess(status: StatusRes.success.text)
    //       ? StatusSucess()
    //       : StatusError(content: MyError.endCallFailure),
    //   response: SimpResponse(),
    // );
    var res = await postWithBody(
      api: '${buildType.name}/calls/$channelName/end',
      body: {},
      onConvert: (p0) => SimpResponse.fromMap(p0 ?? {}),
    );
    return WrapResponse(
      statusResponse: isSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.endCallFailure),
      response: res ?? SimpResponse(),
    );
  }

  Future<WrapResponse<GetListMotionResponse>> getListMotion() async {
    var res = await get(
      route: '${buildType.name}/vrms/motions',
      onConvert: (p0) => GetListMotionResponse.fromJson(p0 ?? {}),
    );
    return WrapResponse(
        statusResponse: StatusSucess(),
        response: GetListMotionResponse(
          status: StatusRes.success,
          data: [
            DataListMotion(id: 1, nameMotion: 'VRMA_01', nameView: 'クオロン'),
            DataListMotion(id: 2, nameMotion: 'VRMA_02', nameView: 'ようこそ'),
            DataListMotion(id: 3, nameMotion: 'VRMA_03', nameView: 'ヴォタイ'),
            DataListMotion(id: 4, nameMotion: 'VRMA_04', nameView: 'いいね'),
            DataListMotion(id: 5, nameMotion: 'VRMA_05', nameView: '質問の内容'),
            DataListMotion(id: 6, nameMotion: 'VRMA_06', nameView: '学校に戻る'),
            DataListMotion(id: 7, nameMotion: 'VRMA_07', nameView: '学校に戻る'),
          ],
        ));
    // return WrapResponse(
    //   statusResponse: isStatusSuccess(status: res?.status)
    //       ? StatusSucess()
    //       : StatusError(content: res?.message ?? MyError.getListMotionFailure),
    //   response: res ?? GetListMotionResponse(),
    // );
  }

  Stream<int> listenIdolIdInCall({required String callId}) {
    return FirebaseFirestore.instance
        .collection('calls')
        .doc(callId)
        .withConverter(
            fromFirestore: (snapshot, option) {
              if (snapshot.data() != null &&
                  snapshot.data()!.containsKey("idol_id")) {
                return snapshot.data()!['idol_id'] ?? 0;
              } else {
                return 0;
              }
            },
            toFirestore: (value, option) => {'idol_id': value})
        .snapshots()
        .map((event) {
      return event.data() ?? 0;
    });
  }

  Stream<int> listenIdolAdminIdInCall({required String callId}) {
    return FirebaseFirestore.instance
        .collection('calls')
        .doc(callId)
        .withConverter(
            fromFirestore: (snapshot, option) {
              if (snapshot.data() != null &&
                  snapshot.data()!.containsKey("idol_admin_id")) {
                return snapshot.data()!['idol_admin_id'] ?? 0;
              } else {
                return 0;
              }
            },
            toFirestore: (value, option) => {'idol_admin_id': value})
        .snapshots()
        .map((event) {
      return event.data() ?? 0;
    });
  }

  Stream<int> listenMotionIdInCall({required String callId}) {
    return FirebaseFirestore.instance
        .collection('calls')
        .doc(callId)
        .withConverter(
            fromFirestore: (snapshot, option) {
              if (snapshot.data() != null &&
                  snapshot.data()!.containsKey("motion_id")) {
                return snapshot.data()!['motion_id'] ?? -1;
              } else {
                return -2;
              }
            },
            toFirestore: (value, option) => {'motion_id': value})
        .snapshots()
        .map((event) {
      return event.data() ?? -3;
    });
  }

  Stream<int> listenMotionAdminIdInCall({required String callId}) {
    return FirebaseFirestore.instance
        .collection('calls')
        .doc(callId)
        .withConverter(
            fromFirestore: (snapshot, option) {
              if (snapshot.data() != null &&
                  snapshot.data()!.containsKey("motion_admin_id")) {
                return snapshot.data()!['motion_admin_id'] ?? 0;
              } else {
                return 0;
              }
            },
            toFirestore: (value, option) => {'motion_admin_id': value})
        .snapshots()
        .map((event) {
      return event.data() ?? 0;
    });
  }

  Future<List<MotionIdolModel>> getListMotionNew(int idolId) async {
    try {
      var response = await get(
        route: '${buildType.name}/vrms/motions?idol_id=$idolId',
        onConvert: (p0) => GetMotionIdolResponse.fromJson(p0 ?? {}),
      );
      return response?.data ?? [];
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }

  Future<WrapResponse<SimpRes>> changeMotion(
      {required String roomId, required int motionId}) async {
    var res = await postWithBody(
      api: '${buildType.name}/calls/$roomId/change_motion',
      body: {"motion_id": motionId},
      onConvert: (p0) => SimpRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.getListMotionFailure),
      response: res ?? SimpRes(),
    );
  }

  Future<WrapResponse<SimpRes>> updateUidFirebase(
      {required int uid, required String channel}) async {
    var res = await postWithBody(
      api: '${buildType.name}/calls/$channel/agora_uid',
      body: {"uid": '$uid'},
      onConvert: (p0) => SimpRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(
              content: res?.message ?? MyError.updateUidToFirebaseFailure),
      response: res ?? SimpRes(),
    );
  }
}
