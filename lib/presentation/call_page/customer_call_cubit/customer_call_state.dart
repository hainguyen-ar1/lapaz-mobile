part of 'customer_call_cubit.dart';

enum CallStatus { connecting, connected, end }

enum UserShowVrm { admin, talent }

class CustomerCallState extends Equatable {
  final bool micOn;
  final bool cameraOn;
  final CallStatus callStatus;
  final String agoraToken;
  final String channelName;
  final UserShowVrm userShowVrm;
  final String currentVrm;
  final String currentVrma;
  final List<int> listUserInRoom;
  final int listChange;

  const CustomerCallState(
      {required this.micOn,
      required this.cameraOn,
      required this.callStatus,
      required this.agoraToken,
      required this.userShowVrm,
      required this.currentVrm,
      required this.currentVrma,
      required this.listUserInRoom,
      required this.listChange,
      required this.channelName});

  @override
  List<Object> get props => [
        micOn,
        cameraOn,
        callStatus,
        agoraToken,
        channelName,
        userShowVrm,
        currentVrm,
        listUserInRoom,
        currentVrma,
        listChange
      ];

  CustomerCallState copyWith({
    bool? micOn,
    bool? cameraOn,
    CallStatus? callStatus,
    String? agoraToken,
    String? channelName,
    UserShowVrm? userShowVrm,
    String? currentVrm,
    String? currentVrma,
    List<int>? listUserInRoom,
    int? listChange,
  }) {
    return CustomerCallState(
      micOn: micOn ?? this.micOn,
      cameraOn: cameraOn ?? this.cameraOn,
      callStatus: callStatus ?? this.callStatus,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
      userShowVrm: userShowVrm ?? this.userShowVrm,
      currentVrm: currentVrm ?? this.currentVrm,
      currentVrma: currentVrma ?? this.currentVrma,
      listUserInRoom: listUserInRoom ?? this.listUserInRoom,
      listChange: listChange ?? this.listChange,
    );
  }
}
