part of 'customer_call_cubit.dart';

class CustomerCallState extends Equatable {
  final bool micOn;
  final bool cameraOn;
  final bool callEnd;
  final String agoraToken;
  final String channelName;
  const CustomerCallState(
      {required this.micOn,
      required this.cameraOn,
      required this.callEnd,
      required this.agoraToken,
      required this.channelName});

  @override
  List<Object> get props => [
        micOn,
        cameraOn,
        callEnd,
        agoraToken,
        channelName,
      ];

  CustomerCallState copyWith({
    bool? micOn,
    bool? cameraOn,
    bool? callEnd,
    String? agoraToken,
    String? channelName,
  }) {
    return CustomerCallState(
      micOn: micOn ?? this.micOn,
      cameraOn: cameraOn ?? this.cameraOn,
      callEnd: callEnd ?? this.callEnd,
      agoraToken: agoraToken ?? this.agoraToken,
      channelName: channelName ?? this.channelName,
    );
  }
}
