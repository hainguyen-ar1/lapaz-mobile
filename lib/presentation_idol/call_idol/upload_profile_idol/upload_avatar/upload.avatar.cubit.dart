import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/idol/avatar.idol.model.dart';
import 'package:lapaz/data/model/idol/motion.idol.model.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';

import 'upload.avatar.cubit.state.dart';

class UploadAvatarCubit extends Cubit<UploadAvatarCubitState> {
  final IdolRepo idolRepo = IdolRepo();
  final String roomId;
  UploadAvatarCubit({required this.roomId})
      : super(UploadAvatarCubitState(
            status: UploadAvatarStatus.initial,
            listAvatar: [AvatarIdolModel(id: -1)],
            listMotion: [MotionIdolModel(id: -1)])) {
    getData();
  }
  getData() async {
    emit(state.copyWith(status: UploadAvatarStatus.loading));
    var listGet = await idolRepo.getListAvatar();
    emit(state.copyWith(
        status: UploadAvatarStatus.success,
        listAvatar: [...state.listAvatar, ...listGet]));
    for (var i = 0; i < listGet.length; i++) {
      if (listGet[i].active == true) {
        emit(state.copyWith(idAvatarSelect: listGet[i].id));
        break;
      }
    }
    getMotion();
  }

  getMotion() async {
    if (state.idAvatarSelect == null) {
      return;
    }
    emit(state.copyWith(status: UploadAvatarStatus.loading));
    var listMotion = await idolRepo.getListMotion(state.idAvatarSelect!);
    emit(state.copyWith(
        status: UploadAvatarStatus.success,
        listMotion: [MotionIdolModel(id: -1), ...listMotion]));
  }

  uploadMotion() async {
    if (state.idAvatarSelect == null) {
      return;
    }
    
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['vrma', 'bvh'],
    );
    emit(state.copyWith(status: UploadAvatarStatus.loading));
    if (result != null) {
      Uint8List? fileBytes = result.files.first.bytes;
      String fileName = result.files.first.name;
      if (fileBytes != null) {
        var check = await idolRepo.uploadMotion(
          fileName: fileName,
          fileBytes: fileBytes,
          idolId: state.idAvatarSelect!,
        );
        if (check != null) {
          List<MotionIdolModel> listNew = List.generate(
              state.listMotion.length, (index) => state.listMotion[index]);
          listNew.insert(1, check);
          emit(state.copyWith(
            status: UploadAvatarStatus.success,
            listMotion: listNew,
          ));
        } else {
          emit(state.copyWith(status: UploadAvatarStatus.error));
        }
      }
    } else {
      emit(state.copyWith(status: UploadAvatarStatus.error));
    }
  }

  Future<bool> uploadVrm({
    required Uint8List fileBytesVrm,
    required String fileNameVrm,
    required Uint8List fileBytesImage,
    required String fileNameImage,
  }) async {
    emit(state.copyWith(status: UploadAvatarStatus.loading));
    var check = await IdolRepo().uploadAvater(
        fileBytesVrm: fileBytesVrm,
        fileNameVrm: fileNameVrm,
        fileBytesImage: fileBytesImage,
        fileNameImage: fileNameImage);
    if (check != null) {
      List<AvatarIdolModel> listNew = List.generate(
          state.listAvatar.length, (index) => state.listAvatar[index]);
      listNew.insert(1, check);
      emit(state.copyWith(
        status: UploadAvatarStatus.success,
        listAvatar: listNew,
      ));
    } else {
      emit(state.copyWith(status: UploadAvatarStatus.error));
    }
    return check != null;
  }

  void selectAvatar(AvatarIdolModel avatarIdolModel) async {
    emit(state.copyWith(status: UploadAvatarStatus.loading));
    var check = await idolRepo.changeIdol(
        idolId: avatarIdolModel.id,
        roomId: roomId,
        idolName: avatarIdolModel.name ?? "");
    if (check) {
      emit(state.copyWith(idAvatarSelect: avatarIdolModel.id));
    }
    emit(state.copyWith(status: UploadAvatarStatus.success));
    getMotion();
  }
}
