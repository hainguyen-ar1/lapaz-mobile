part of 'call_idol_cubit.dart';

class CallIdolState extends Equatable {
  final bool micOn;
  final bool showMotion;
  final CallStatus callStatus;
  final String agoraToken;
  final String channelName;
  final List<DataListMotion> listMotion;
  final DataListMotion motionSelected;
  const CallIdolState(
      {required this.micOn,
      required this.showMotion,
      required this.callStatus,
      required this.agoraToken,
      required this.listMotion,
      required this.motionSelected,
      required this.channelName});

  @override
  List<Object> get props => [
        micOn,
        callStatus,
        agoraToken,
        channelName,
        listMotion,
        motionSelected,
        showMotion
      ];

  CallIdolState copyWith({
    bool? micOn,
    bool? showMotion,
    CallStatus? callStatus,
    String? agoraToken,
    String? channelName,
    List<DataListMotion>? listMotion,
    DataListMotion? motionSelected,
  }) {
    return CallIdolState(
      micOn: micOn ?? this.micOn,
      showMotion: showMotion ?? this.showMotion,
      callStatus: callStatus ?? this.callStatus,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
      listMotion: listMotion ?? this.listMotion,
      motionSelected: motionSelected ?? this.motionSelected,
    );
  }
}
