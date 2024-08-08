import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

import 'popup.upload.avatar.cubit.dart';
import 'popup.upload.avatar.cubit.state.dart';

class PopupUploadAvatar extends StatelessWidget {
  const PopupUploadAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        textStyle: const TextStyle(fontFamily: 'NotoSansJP'),
        color: Colors.transparent,
        child: BlocBuilder<PopupUploadAvatarCubit, PopupUploadAvatarCubitState>(
          builder: (context, state) {
            return Container(
              height: 305,
              width: 500,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Column(
                children: [
                  Text(
                    StringContent.titlePopupUploadAvatar.text,
                    style: MyTextStyle.weight500With(size: 20, lineHeight: 29)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                          child: Text(
                        StringContent.titleVrmUpload.text,
                        style:
                            MyTextStyle.weight500With(size: 14, lineHeight: 29)
                                .copyWith(color: MyColor.neutral900),
                      )),
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: 35,
                          decoration: BoxDecoration(
                              border: Border.all(color: MyColor.neutral900),
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<PopupUploadAvatarCubit>()
                                      .uploadVrm();
                                },
                                child: Container(
                                  margin:
                                      const EdgeInsets.only(left: 5, right: 10),
                                  height: 25,
                                  width: 75,
                                  decoration: BoxDecoration(
                                    color: MyColor.neutral100,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Upload",
                                      style: MyTextStyle.weight500With(
                                              size: 14, lineHeight: 14)
                                          .copyWith(color: MyColor.neutral900),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Text(
                                state.fileNameVrm ?? "",
                                style: MyTextStyle.weight500With(
                                        size: 14, lineHeight: 14)
                                    .copyWith(color: MyColor.neutral900),
                              ))
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 30,
                    child: state.checkVrm == false
                        ? Column(
                            children: [
                              Text(
                                StringContent.requireUploadFile.text,
                                style: MyTextStyle.body1
                                    .copyWith(color: MyColor.err),
                              )
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: Text(
                        StringContent.titleImageUpload.text,
                        style:
                            MyTextStyle.weight500With(size: 14, lineHeight: 29)
                                .copyWith(color: MyColor.neutral900),
                      )),
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: 35,
                          decoration: BoxDecoration(
                              border: Border.all(color: MyColor.neutral900),
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<PopupUploadAvatarCubit>()
                                      .uploadAvatar();
                                },
                                child: Container(
                                  margin:
                                      const EdgeInsets.only(left: 5, right: 10),
                                  height: 25,
                                  width: 75,
                                  decoration: BoxDecoration(
                                    color: MyColor.neutral100,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Upload",
                                      style: MyTextStyle.weight500With(
                                              size: 14, lineHeight: 14)
                                          .copyWith(color: MyColor.neutral900),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Text(
                                state.fileNameImage ?? "",
                                style: MyTextStyle.weight500With(
                                        size: 14, lineHeight: 14)
                                    .copyWith(color: MyColor.neutral900),
                              ))
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 30,
                    child: state.checkAvatar == false
                        ? Column(
                            children: [
                              Text(
                                StringContent.requireUploadFile.text,
                                style: MyTextStyle.body1
                                    .copyWith(color: MyColor.err),
                              )
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          context.pop();
                        },
                        child: Container(
                          height: 40,
                          width: 200,
                          decoration: BoxDecoration(
                            color: MyColor.neutral300,
                            border:
                                Border.all(color: MyColor.neutral100, width: 3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(StringContent.cancel.text,
                                textAlign: TextAlign.center,
                                style: MyTextStyle.weight700With(
                                        size: 16, lineHeight: 23)
                                    .copyWith(color: Colors.white)),
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () async {
                          var check = context
                              .read<PopupUploadAvatarCubit>()
                              .checkData();
                          if (check) {
                            context.pop(DataUploadAvatar(
                              fileBytesVrm: state.fileBytesVrm!,
                              fileNameVrm: state.fileNameVrm!,
                              fileBytesImage: state.fileBytesImage!,
                              fileNameImage: state.fileNameImage!,
                            ));
                          }
                        },
                        child: Container(
                          height: 40,
                          width: 200,
                          decoration: BoxDecoration(
                            color: MyColor.primary500,
                            border:
                                Border.all(color: MyColor.primary300, width: 3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(StringContent.send.text,
                                textAlign: TextAlign.center,
                                style: MyTextStyle.weight700With(
                                        size: 16, lineHeight: 23)
                                    .copyWith(color: Colors.white)),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class DataUploadAvatar {
  final Uint8List fileBytesVrm;
  final String fileNameVrm;
  final Uint8List fileBytesImage;
  final String fileNameImage;

  const DataUploadAvatar({
    required this.fileBytesVrm,
    required this.fileNameVrm,
    required this.fileBytesImage,
    required this.fileNameImage,
  });
}
