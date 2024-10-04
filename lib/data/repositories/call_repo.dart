import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/call/join_call.res.dart';
import 'package:lapaz/data/model/call/start_call.res.dart';
import 'package:lapaz/data/model/call/user_mute.dart';
import 'package:lapaz/data/model/idol/motion.idol.model.dart';
import 'package:lapaz/data/services/call_service.dart';

class CallRepo {
  final CallService _callService;

  CallRepo({CallService? callService})
      : _callService = callService ?? CallService() {
    _callService.initEgine();
  }

  get engine => _callService.engine;
  Stream<int?> get partnerRemoteUid =>
      _callService.userRemoteUid.asBroadcastStream();
  Stream<int?> get userLocalUid =>
      _callService.userLocalUid.asBroadcastStream();
  Stream<int?> get userLeave => _callService.userLeave.asBroadcastStream();
  Stream<int?> get volumePartnerTalking =>
      _callService.volumePartnerTalking.asBroadcastStream();
  Stream<bool?> get isTalking =>
      _callService.userRemoteIsTalking.asBroadcastStream();
  Stream<MicUserUid?> get userRemoteMute =>
      _callService.userRemoteMute.asBroadcastStream();

  Future<void> listenConnecting(
      {required String token,
      required String channelName,
      required Function(bool) onSuccess}) async {
    await _callService.connectToAgora(
        token: token, channelName: channelName, onSuccess: onSuccess);
  }

  endCallAgora() {
    _callService.endCallAgora();
    print('endCall repository');
  }

  changeMic({required bool micOn}) async {
    micOn ? await _callService.unMuteVoice() : await _callService.muteVoice();
  }

  void changeCamera({required bool cameraOn}) async {
    cameraOn ? await _callService.onCamera() : await _callService.offCamera();
  }

  Future<WrapResponse<StartCallRes>> startCall() async {
    final res = await _callService.startCall();
    return res;
  }

  Future<WrapResponse<JoinCallRes>> joinCallServer(
      {required String tabletId}) async {
    final res = await _callService.joinCall(tabletId: tabletId);
    return res;
  }

  Future<WrapResponse<JoinCallRes>> tabletJoinCall(
      {required String roomId}) async {
    final res = await _callService.tabletJoinCall(roomId: roomId);
    return res;
  }

  Future<WrapResponse<SimpResponse>> endCall(
      {required String channelName}) async {
    final res = await _callService.endCall(channelName: channelName);
    return res;
  }

  Future<WrapResponse<GetListMotionResponse>> getListMotion() async {
    final res = await _callService.getListMotion();
    return res;
  }

  Stream<int> listenIdolIdInCall({required String callId}) {
    return _callService.listenIdolIdInCall(callId: callId);
  }

  Stream<int> listenIdolAdminIdInCall({required String callId}) {
    return _callService.listenIdolAdminIdInCall(callId: callId);
  }

  Stream<int> listenMotionIdInCall({required String callId}) {
    return _callService.listenMotionIdInCall(callId: callId);
  }

  Stream<int> listenMotionAdminIdInCall({required String callId}) {
    return _callService.listenMotionAdminIdInCall(callId: callId);
  }

  Future<List<MotionIdolModel>> getListMotionNew(int idolId) async {
    return await _callService.getListMotionNew(idolId);
  }

  Future<WrapResponse<SimpRes>> changeMotion(
      {required String roomId, required int motionId}) async {
    final res =
        await _callService.changeMotion(roomId: roomId, motionId: motionId);
    return res;
  }

  Future<WrapResponse<SimpRes>> updateUidFirebase(
      {required int uid, required String channel}) async {
    var res = await _callService.updateUidFirebase(uid: uid, channel: channel);
    return res;
  }
}
