import 'package:lapaz/data/services/call_service.dart';

class CallRepo {
  final CallService _callService;

  CallRepo({CallService? callService})
      : _callService = callService ?? CallService() {
    _callService.initEgine();
  }

  get engine => _callService.engine;
  Stream<int?> get viewPartner =>
      _callService.userRemoteUid.asBroadcastStream();
  Stream<int?> get viewCurrent => _callService.userJoinRoom.asBroadcastStream();

  Future<void> listenConnecting(token, channelName) async {
    await _callService.connectToAgora(token, channelName);
  }

  endCall() {
    _callService.endCall();
    print('endCall repository');
  }

  void changeMic({required bool micOn}) {
    micOn ? _callService.unMuteVoice() : _callService.muteVoice();
  }

  void changeCamera({required bool cameraOn}) {
    cameraOn ? _callService.onCamera() : _callService.offCamera();
  }
}
