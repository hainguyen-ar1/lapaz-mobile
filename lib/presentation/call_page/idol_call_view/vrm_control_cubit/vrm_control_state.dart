part of 'vrm_control_cubit.dart';

class VrmControlState extends Equatable {
  final UserShowVrm userControlVrm;
  final String currentVrm;
  final String currentVrma;
  const VrmControlState(
      {required this.userControlVrm,
      required this.currentVrm,
      required this.currentVrma});

  @override
  List<Object> get props => [userControlVrm, currentVrm, currentVrma];

  VrmControlState copyWith({
    UserShowVrm? userControlVrm,
    String? currentVrm,
    String? currentVrma,
  }) {
    return VrmControlState(
      userControlVrm: userControlVrm ?? this.userControlVrm,
      currentVrm: currentVrm ?? this.currentVrm,
      currentVrma: currentVrma ?? this.currentVrma,
    );
  }
}
