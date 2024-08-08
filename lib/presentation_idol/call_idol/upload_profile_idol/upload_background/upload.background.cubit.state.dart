import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/idol/background.idol.model.dart';

class UploadBackgroundCubitState extends Equatable {
  final UploadBackgroundStatus status;
  final List<BackgroundIdolModel> listBackground;
  final int? idBackgroundSelect;
  const UploadBackgroundCubitState({
    required this.status,
    required this.listBackground,
    this.idBackgroundSelect,
  });

  UploadBackgroundCubitState copyWith({
    UploadBackgroundStatus? status,
    List<BackgroundIdolModel>? listBackground,
    int? idBackgroundSelect,
  }) {
    return UploadBackgroundCubitState(
      status: status ?? this.status,
      listBackground: listBackground ?? this.listBackground,
      idBackgroundSelect: idBackgroundSelect ?? this.idBackgroundSelect,
    );
  }

  @override
  List<Object?> get props => [status, idBackgroundSelect];
}

enum UploadBackgroundStatus { initial, loading, success, error }
