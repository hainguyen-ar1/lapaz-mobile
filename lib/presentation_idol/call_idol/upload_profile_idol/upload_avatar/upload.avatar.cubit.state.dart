import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/idol/avatar.idol.model.dart';
import 'package:lapaz/data/model/idol/motion.idol.model.dart';

class UploadAvatarCubitState extends Equatable {
  final UploadAvatarStatus status;
  final List<AvatarIdolModel> listAvatar;
  final List<MotionIdolModel> listMotion;
  final int? idAvatarSelect;
  const UploadAvatarCubitState({
    required this.status,
    required this.listAvatar,
    required this.listMotion,
    this.idAvatarSelect,
  });

  UploadAvatarCubitState copyWith({
    UploadAvatarStatus? status,
    List<AvatarIdolModel>? listAvatar,
    List<MotionIdolModel>? listMotion,
    int? idAvatarSelect,
  }) {
    return UploadAvatarCubitState(
      status: status ?? this.status,
      listAvatar: listAvatar ?? this.listAvatar,
      listMotion: listMotion ?? this.listMotion,
      idAvatarSelect: idAvatarSelect ?? this.idAvatarSelect,
    );
  }

  @override
  List<Object?> get props =>
      [status, listAvatar, listAvatar.length, idAvatarSelect, listMotion, listMotion.length];
}

enum UploadAvatarStatus { initial, loading, success, error }
