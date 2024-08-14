// ignore_for_file: use_build_context_synchronously

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'popup_upload_avatar/popup.upload.avatar.cubit.dart';
import 'popup_upload_avatar/popup.upload.avatar.dart';
import 'upload.avatar.cubit.dart';
import 'upload.avatar.cubit.state.dart';

class UploadAvatarView extends StatelessWidget {
  const UploadAvatarView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadAvatarCubit, UploadAvatarCubitState>(
      builder: (context, state) {
        return Stack(
          children: [
            Positioned.fill(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringContent.uploadVrm.text,
                    style: MyTextStyle.weight500With(size: 20, lineHeight: 29)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: 736,
                    height: 360,
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: state.listAvatar
                            .map((element) => element.id == -1
                                ? GestureDetector(
                                    onTap: () async {
                                      var response = await showDialog(
                                          context: context,
                                          builder: (context) => BlocProvider(
                                                create: (context) =>
                                                    PopupUploadAvatarCubit(),
                                                child:
                                                    const PopupUploadAvatar(),
                                              ));
                                      if (response != null &&
                                          response is DataUploadAvatar) {
                                        context
                                            .read<UploadAvatarCubit>()
                                            .uploadVrm(
                                                fileBytesVrm:
                                                    response.fileBytesVrm,
                                                fileNameVrm:
                                                    response.fileNameVrm,
                                                fileBytesImage:
                                                    response.fileBytesImage,
                                                fileNameImage:
                                                    response.fileNameImage);
                                      }
                                    },
                                    child: Container(
                                      width: 172,
                                      height: 172,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: MyColor.neutral100),
                                      child: const Center(
                                        child: Icon(Icons.add,
                                            color: MyColor.neutral400,
                                            size: 30),
                                      ),
                                    ),
                                  )
                                : GestureDetector(
                                    onTap: () {
                                      context
                                          .read<UploadAvatarCubit>()
                                          .selectAvatar(element);
                                    },
                                    child: Container(
                                      width: 172,
                                      height: 172,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: MyColor.neutral100),
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: CachedNetworkImage(
                                              imageUrl: element
                                                      .imageDocument?.urlPath ??
                                                  "",
                                              imageBuilder:
                                                  (context, imageProvider) =>
                                                      Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    image: DecorationImage(
                                                        image: imageProvider,
                                                        fit: BoxFit.cover)),
                                              ),
                                              placeholder: (context, url) =>
                                                  const Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              ),
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: state.idAvatarSelect ==
                                                    element.id
                                                ? Container(
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                          width: 2,
                                                          color: MyColor
                                                              .primary500),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      color: MyColor.neutral900
                                                          .withOpacity(0.5),
                                                    ),
                                                    child: const Center(
                                                      child: Icon(
                                                        Icons.done,
                                                        color: Colors.white,
                                                        size: 26,
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox.shrink(),
                                          )
                                        ],
                                      ),
                                    ),
                                  ))
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    StringContent.uploadMotion.text,
                    style: MyTextStyle.weight500With(size: 20, lineHeight: 29)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: state.listMotion.length < 9
                        ? Row(
                            children: state.listMotion
                                .map((item) => item.id == -1
                                    ? GestureDetector(
                                        onTap: () async {
                                          context
                                              .read<UploadAvatarCubit>()
                                              .uploadMotion();
                                        },
                                        child: Container(
                                          width: 56,
                                          height: 56,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: Colors.black
                                                  .withOpacity(0.1)),
                                          child: const Center(
                                            child: Icon(Icons.add,
                                                color: MyColor.neutral400,
                                                size: 30),
                                          ),
                                        ),
                                      )
                                    : Container(
                                        height: 56,
                                        padding: const EdgeInsets.all(10),
                                        margin: const EdgeInsets.only(left: 16),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color:
                                                Colors.black.withOpacity(0.1)),
                                        child: Center(
                                          child: Text(
                                            item.name ?? "",
                                            style: MyTextStyle.weight500With(
                                                    size: 14, lineHeight: 15)
                                                .copyWith(
                                                    color: MyColor.neutral900),
                                          ),
                                        ),
                                      ))
                                .toList())
                        : Row(
                            children: [
                              for (var i = 1; i < state.listMotion.length; i++)
                                Container(
                                  height: 56,
                                  padding: const EdgeInsets.all(10),
                                  margin: const EdgeInsets.only(right: 16),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.black.withOpacity(0.1)),
                                  child: Center(
                                    child: Text(
                                      state.listMotion[i].name ?? "",
                                      style: MyTextStyle.weight500With(
                                              size: 14, lineHeight: 15)
                                          .copyWith(color: MyColor.neutral900),
                                    ),
                                  ),
                                )
                            ],
                          ),
                  )
                ],
              ),
            ),
            Positioned.fill(
              child: state.status == UploadAvatarStatus.loading
                  ? Container(
                      color: MyColor.textGreyLabel.withOpacity(0.05),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : const SizedBox.shrink(),
            )
          ],
        );
      },
    );
  }
}
