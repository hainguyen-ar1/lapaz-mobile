import 'dart:typed_data';

import 'package:equatable/equatable.dart';

class PopupUploadAvatarCubitState extends Equatable {
  final Uint8List? fileBytesVrm;
  final String? fileNameVrm;
  final Uint8List? fileBytesImage;
  final String? fileNameImage;
  final bool? checkVrm;
  final bool? checkAvatar;
  const PopupUploadAvatarCubitState({
    this.fileBytesImage,
    this.fileNameImage,
    this.fileBytesVrm,
    this.fileNameVrm,
    this.checkVrm,
    this.checkAvatar,
  });

  PopupUploadAvatarCubitState copyWith({
    Uint8List? fileBytesVrm,
    String? fileNameVrm,
    Uint8List? fileBytesImage,
    String? fileNameImage,
    bool? checkVrm,
    bool? checkAvatar,
  }) {
    return PopupUploadAvatarCubitState(
      fileBytesVrm: fileBytesVrm ?? this.fileBytesVrm,
      fileNameVrm: fileNameVrm ?? this.fileNameVrm,
      fileBytesImage: fileBytesImage ?? this.fileBytesImage,
      fileNameImage: fileNameImage ?? this.fileNameImage,
      checkVrm: checkVrm ?? this.checkVrm,
      checkAvatar: checkAvatar ?? this.checkAvatar,
    );
  }

  @override
  List<Object?> get props => [
        fileBytesVrm,
        fileNameVrm,
        fileNameVrm,
        fileNameImage,
        checkVrm,
        checkAvatar
      ];
}
