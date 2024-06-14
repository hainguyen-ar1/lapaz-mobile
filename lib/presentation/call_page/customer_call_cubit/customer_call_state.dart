part of 'customer_call_cubit.dart';

enum CallStatus { connecting, connected, end }
class CustomerCallState extends Equatable {
  final bool micOn;
  final bool cameraOn;
  final CallStatus callStatus;
  final String agoraToken;
  final String channelName;
  const CustomerCallState(
      {required this.micOn,
      required this.cameraOn,
      required this.callStatus,
      required this.agoraToken,
      required this.channelName});

  @override
  List<Object> get props => [
        micOn,
        cameraOn,
        callStatus,
        agoraToken,
        channelName,
      ];

  CustomerCallState copyWith({
    bool? micOn,
    bool? cameraOn,
    CallStatus? callStatus,
    String? agoraToken,
    String? channelName,
  }) {
    return CustomerCallState(
      micOn: micOn ?? this.micOn,
      cameraOn: cameraOn ?? this.cameraOn,
      callStatus: callStatus ?? this.callStatus,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
    );
  }
}
