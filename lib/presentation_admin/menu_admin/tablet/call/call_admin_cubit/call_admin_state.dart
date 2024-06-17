part of 'call_admin_cubit.dart';

class CallAdminState extends Equatable {
  final bool micOn;
  final CallStatus callStatus;
  final String agoraToken;
  final String channelName;
  const CallAdminState(
      {required this.micOn,
      required this.callStatus,
      required this.agoraToken,
      required this.channelName});

  @override
  List<Object> get props => [micOn, callStatus, agoraToken, channelName];

  CallAdminState copyWith({
    bool? micOn,
    CallStatus? callStatus,
    String? agoraToken,
    String? channelName,
  }) {
    return CallAdminState(
      micOn: micOn ?? this.micOn,
      callStatus: callStatus ?? this.callStatus,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
    );
  }
}
