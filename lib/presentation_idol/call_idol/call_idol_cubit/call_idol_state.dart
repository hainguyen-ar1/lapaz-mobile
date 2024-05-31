part of 'call_idol_cubit.dart';

class CallIdolState extends Equatable {
  final bool micOn;
  final bool callEnd;
  final String agoraToken;
  final String channelName;
  const CallIdolState(
      {required this.micOn,
      required this.callEnd,
      required this.agoraToken,
      required this.channelName});

  @override
  List<Object> get props => [micOn, callEnd, agoraToken, channelName];

  CallIdolState copyWith({
    bool? micOn,
    bool? callEnd,
    String? agoraToken,
    String? channelName,
  }) {
    return CallIdolState(
      micOn: micOn ?? this.micOn,
      callEnd: callEnd ?? this.callEnd,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
    );
  }
}
