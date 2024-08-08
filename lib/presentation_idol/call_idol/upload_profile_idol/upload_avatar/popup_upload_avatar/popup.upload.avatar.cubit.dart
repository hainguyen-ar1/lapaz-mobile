import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'popup.upload.avatar.cubit.state.dart';

class PopupUploadAvatarCubit extends Cubit<PopupUploadAvatarCubitState> {
  PopupUploadAvatarCubit() : super(const PopupUploadAvatarCubitState());

  void uploadVrm() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['vrm'],
    );

    if (result != null) {
      Uint8List? fileBytes = result.files.first.bytes;
      String fileName = result.files.first.name;
      if (fileBytes != null) {
        emit(state.copyWith(
          fileBytesVrm: fileBytes,
          fileNameVrm: fileName,
          checkVrm: true,
        ));
      }
    }
  }

  void uploadAvatar() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null) {
      Uint8List? fileBytes = result.files.first.bytes;
      String fileName = result.files.first.name;
      if (fileBytes != null) {
        emit(state.copyWith(
          fileBytesImage: fileBytes,
          fileNameImage: fileName,
          checkAvatar: true,
        ));
      }
    }
  }

  bool checkData() {
    emit(state.copyWith(
      checkVrm: state.fileBytesVrm != null && state.fileNameVrm != null,
      checkAvatar: state.fileBytesImage != null && state.fileNameImage != null,
    ));
    return state.fileBytesVrm != null &&
        state.fileNameVrm != null &&
        state.fileBytesImage != null &&
        state.fileNameImage != null;
  }
}
