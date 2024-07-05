import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/call/join_call.res.dart';
import 'package:lapaz/data/model/call/start_call.res.dart';
import 'package:lapaz/data/services/base_services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rxdart/rxdart.dart';

class CallService extends BaseService {
  late RtcEngine _engine;
  BehaviorSubject<int?> userJoinRoom = BehaviorSubject<int?>();
  BehaviorSubject<int?> userRemoteUid = BehaviorSubject<int?>();
  BehaviorSubject<int?> userLeave = BehaviorSubject<int?>();
  BehaviorSubject<bool?> userRemoteIsTalking = BehaviorSubject<bool?>();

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
      appId: 'dde173f80f0e423b982456dbb05fcb9d',
      channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
    ));

    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onError: (ErrorCodeType err, String msg) {
          print('---[onError] err: $err, msg: $msg');
        },
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          print('----connection.localUid: ${connection.localUid}');
          userJoinRoom.add(connection.localUid);
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          print('---userJoin $remoteUid');
          userRemoteUid.add(remoteUid);
        },
        onUserOffline: (RtcConnection connection, int remoteUid,
            UserOfflineReasonType reason) {
          userLeave.add(remoteUid);
          // userRemoteUid.add(null);
          endCallAgora();
        },
        onLeaveChannel: (connection, stats) {
          // userJoinRoom.add(null);

          print('---local leaveChannel');
        },
        onTokenPrivilegeWillExpire: (RtcConnection connection, String token) {},
        onAudioVolumeIndication:
            (connection, speakers, speakerNumber, totalVolume) {
          var hasPartner = false;
          for (var element in speakers) {
            print('---speaker: ${element.uid} - ${element.volume}');
            if (userRemoteUid.hasValue) {
              if (element.uid == userRemoteUid.value) {
                hasPartner = true;
                if ((element.volume ?? 0) > 10) {
                  userRemoteIsTalking.add(true);
                  return;
                }
              }
            }
          }
          if (hasPartner) {
            userRemoteIsTalking.add(false);
          }
        },
      ),
    );
    await _engine.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
    await _engine.enableVideo();
    await _engine.enableAudioVolumeIndication(
        interval: 1000, smooth: 3, reportVad: true);
    await _engine.startPreview();
  }

  endCallAgora() async {
    await _engine.leaveChannel();
    await _engine.release();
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
}
