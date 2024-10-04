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
  final bool showInteruptCounting;
  final int timeInteruptCounting;
  final String talentIdFirebase;
  final String adminIdFirebase;
  final bool wasOnTheCall;
  final int idolCallSession;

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
      required this.showInteruptCounting,
      required this.timeInteruptCounting,
      required this.talentIdFirebase,
      required this.adminIdFirebase,
      required this.wasOnTheCall,
      required this.channelName,
      required this.idolCallSession});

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
        listChange,
        showInteruptCounting,
        talentIdFirebase,
        adminIdFirebase,
        timeInteruptCounting,
        wasOnTheCall,
        idolCallSession
      ];

  CustomerCallState copyWith(
      {bool? micOn,
      bool? cameraOn,
      CallStatus? callStatus,
      String? agoraToken,
      String? channelName,
      UserShowVrm? userShowVrm,
      String? currentVrm,
      String? currentVrma,
      List<int>? listUserInRoom,
      int? listChange,
      int? timeInteruptCounting,
      String? talentIdFirebase,
      String? adminIdFirebase,
      bool? wasOnTheCall,
      bool? showInteruptCounting,
      int? idolCallSession}) {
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
        timeInteruptCounting: timeInteruptCounting ?? this.timeInteruptCounting,
        talentIdFirebase: talentIdFirebase ?? this.talentIdFirebase,
        adminIdFirebase: adminIdFirebase ?? this.adminIdFirebase,
        wasOnTheCall: wasOnTheCall ?? this.wasOnTheCall,
        showInteruptCounting: showInteruptCounting ?? this.showInteruptCounting,
        idolCallSession: idolCallSession ?? this.idolCallSession);
  }
}
