import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/idol/background.idol.model.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';

import 'upload.background.cubit.state.dart';

class UploadBackgroundCubit extends Cubit<UploadBackgroundCubitState> {
  final IdolRepo idolRepo = IdolRepo();
  final String roomId;
  UploadBackgroundCubit({required this.roomId})
      : super(UploadBackgroundCubitState(
            status: UploadBackgroundStatus.initial,
            listBackground: [BackgroundIdolModel(id: -1)])) {
    getData();
  }
  getData() async {
    emit(state.copyWith(status: UploadBackgroundStatus.loading));
    var listGet = await idolRepo.getListBackground();
    emit(state.copyWith(
        status: UploadBackgroundStatus.success,
        listBackground: [...state.listBackground, ...listGet]));
    for (var i = 0; i < listGet.length; i++) {
      if (listGet[i].active == true) {
        emit(state.copyWith(idBackgroundSelect: listGet[i].id));
        break;
      }
    }
  }

  void uploadBackground() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    emit(state.copyWith(status: UploadBackgroundStatus.loading));
    if (result != null) {
      Uint8List? fileBytes = result.files.first.bytes;
      String fileName = result.files.first.name;
      if (fileBytes != null) {
        var check = await idolRepo.uploadBackground(
          fileName: fileName,
          fileBytes: fileBytes,
        );
        if (check != null) {
          List<BackgroundIdolModel> listNew = List.generate(
              state.listBackground.length,
              (index) => state.listBackground[index]);
          listNew.insert(1, check);
          emit(state.copyWith(
            status: UploadBackgroundStatus.success,
            listBackground: listNew,
          ));
        } else {
          emit(state.copyWith(status: UploadBackgroundStatus.error));
        }
      }
    } else {
      emit(state.copyWith(status: UploadBackgroundStatus.error));
    }
  }

  void selectBackground(BackgroundIdolModel backgroundIdolModel) async {
    emit(state.copyWith(status: UploadBackgroundStatus.loading));
    var check = await idolRepo.changeBackground(
      backgroundId: backgroundIdolModel.id,
      roomId: roomId,
    );
    if (check) {
      emit(state.copyWith(idBackgroundSelect: backgroundIdolModel.id));
    }
    emit(state.copyWith(status: UploadBackgroundStatus.success));
  }
}
