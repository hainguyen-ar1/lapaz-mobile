part of 'call_admin_cubit.dart';

class CallAdminState extends Equatable {
  final bool micOn;
  final CallStatus callStatus;
  final String agoraToken;
  final String channelName;
  final List<DataListMotion> listMotion;
  final DataListMotion motionSelected;
  final bool showMotion;
  final String tabletIdFirebase;
  final List<int> listUserInRoom;
  final int listChange;
  const CallAdminState(
      {required this.micOn,
      required this.callStatus,
      required this.agoraToken,
      required this.channelName,
      required this.listMotion,
      required this.showMotion,
      required this.tabletIdFirebase,
      required this.listUserInRoom,
      required this.listChange,
      required this.motionSelected});

  @override
  List<Object> get props => [
        micOn,
        callStatus,
        agoraToken,
        channelName,
        listMotion,
        motionSelected,
        showMotion,
        tabletIdFirebase,
        listUserInRoom,
        listChange,
      ];

  CallAdminState copyWith({
    bool? micOn,
    CallStatus? callStatus,
    String? agoraToken,
    String? channelName,
    List<DataListMotion>? listMotion,
    DataListMotion? motionSelected,
    bool? showMotion,
    String? tabletIdFirebase,
    List<int>? listUserInRoom,
    int? listChange,
  }) {
    return CallAdminState(
      micOn: micOn ?? this.micOn,
      callStatus: callStatus ?? this.callStatus,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
      listMotion: listMotion ?? this.listMotion,
      motionSelected: motionSelected ?? this.motionSelected,
      showMotion: showMotion ?? this.showMotion,
      tabletIdFirebase: tabletIdFirebase ?? this.tabletIdFirebase,
      listUserInRoom: listUserInRoom ?? this.listUserInRoom,
      listChange: listChange ?? this.listChange,
    );
  }
}
