part of 'listen.idol.and.motion.cubit.dart';

class ListenIdolAndMotionCubitState extends Equatable {
  final List<DataListMotion> listMotion;
  final int? idolIdSelected;
  final int? motionIdSelected;

  const ListenIdolAndMotionCubitState(
      {
      required this.listMotion,
      this.idolIdSelected,
      this.motionIdSelected,
      });

  @override
  List<Object?> get props => [
        listMotion,
        idolIdSelected,
        motionIdSelected,
      ];

  ListenIdolAndMotionCubitState copyWith({
    List<DataListMotion>? listMotion,
    int? idolIdSelected,
    int? motionIdSelected,
  }) {
    return ListenIdolAndMotionCubitState(
      listMotion: listMotion ?? this.listMotion,
      idolIdSelected: idolIdSelected ?? this.idolIdSelected,
      motionIdSelected: motionIdSelected ?? this.motionIdSelected,
    );
  }
}
