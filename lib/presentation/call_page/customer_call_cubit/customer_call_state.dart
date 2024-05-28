part of 'customer_call_cubit.dart';

class CustomerCallState extends Equatable {
  final bool micOn;
  final bool cameraOn;
  final bool callEnd;
  const CustomerCallState(
      {required this.micOn, required this.cameraOn, required this.callEnd});

  @override
  List<Object> get props => [micOn, cameraOn, callEnd];

  CustomerCallState copyWith({
    bool? micOn,
    bool? cameraOn,
    bool? callEnd,
  }) {
    return CustomerCallState(
      micOn: micOn ?? this.micOn,
      cameraOn: cameraOn ?? this.cameraOn,
      callEnd: callEnd ?? this.callEnd,
    );
  }
}
