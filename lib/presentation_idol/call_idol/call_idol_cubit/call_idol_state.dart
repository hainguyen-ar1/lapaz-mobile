part of 'call_idol_cubit.dart';

class CallIdolState extends Equatable {
  final bool micOn;
  final CallStatus callStatus;
  final String agoraToken;
  final String channelName;
  const CallIdolState(
      {required this.micOn,
      required this.callStatus,
      required this.agoraToken,
      required this.channelName});

  @override
  List<Object> get props => [micOn, callStatus, agoraToken, channelName];

  CallIdolState copyWith({
    bool? micOn,
    CallStatus? callStatus,
    String? agoraToken,
    String? channelName,
  }) {
    return CallIdolState(
      micOn: micOn ?? this.micOn,
      callStatus: callStatus ?? this.callStatus,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
    );
  }
}
