import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:lapaz/data/services/base_services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rxdart/rxdart.dart';

class CallService extends BaseService {
  late RtcEngine _engine;
  BehaviorSubject<int?> userJoinRoom = BehaviorSubject<int?>();
  BehaviorSubject<int?> userRemoteUid = BehaviorSubject<int?>();

  RtcEngine get engine => _engine;
  Future<void> connectToAgora(String token, String channelName) async {
    await initAgora();
    ChannelMediaOptions options = const ChannelMediaOptions(
      clientRoleType: ClientRoleType.clientRoleBroadcaster,
      channelProfile: ChannelProfileType.channelProfileCommunication,
    );

    print('joind group $token và $channelName');
    try {
      await _engine.joinChannel(
        token: token,
        channelId: channelName,
        uid: 3,
        options: const ChannelMediaOptions(),
      );
    } catch (e) {
      print("Loi o day: $e");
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
          print('[onError] err: $err, msg: $msg');
        },
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          userJoinRoom.add(connection.localUid);
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          print('userJoin $remoteUid');
          userRemoteUid.add(remoteUid);
        },
        onUserOffline: (RtcConnection connection, int remoteUid,
            UserOfflineReasonType reason) {
          userRemoteUid.add(null);
          endCall();
        },
        onLeaveChannel: (connection, stats) {
          userJoinRoom.add(null);
          print('leaveChannel');
        },
        onTokenPrivilegeWillExpire: (RtcConnection connection, String token) {},
      ),
    );
    await _engine.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
    await _engine.enableVideo();
    await _engine.startPreview();
  }

  endCall() async {
    await _engine.leaveChannel();
    await _engine.release();
    userRemoteUid.add(null);
    userJoinRoom.add(null);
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
}
