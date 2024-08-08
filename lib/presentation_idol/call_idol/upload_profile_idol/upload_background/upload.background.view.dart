import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'upload.background.cubit.dart';
import 'upload.background.cubit.state.dart';

class UploadBackgroundView extends StatelessWidget {
  const UploadBackgroundView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadBackgroundCubit, UploadBackgroundCubitState>(
      builder: (context, state) {
        return Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: state.listBackground
                      .map((element) => element.id == -1
                          ? GestureDetector(
                              onTap: () async {
                                context
                                    .read<UploadBackgroundCubit>()
                                    .uploadBackground();
                              },
                              child: Container(
                                width: 172,
                                height: 129,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: MyColor.neutral100),
                                child: const Center(
                                  child: Icon(Icons.add,
                                      color: MyColor.neutral400, size: 30),
                                ),
                              ),
                            )
                          : GestureDetector(
                              onTap: () {
                                context
                                    .read<UploadBackgroundCubit>()
                                    .selectBackground(element);
                              },
                              child: Container(
                                width: 172,
                                height: 129,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: MyColor.neutral100),
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            element.document?.urlPath ??
                                                "",
                                        imageBuilder:
                                            (context, imageProvider) =>
                                                Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              image: DecorationImage(
                                                  image: imageProvider,
                                                  fit: BoxFit.cover)),
                                        ),
                                        placeholder: (context, url) =>
                                            const Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      ),
                                    ),
                                    Positioned.fill(
                                      child: state.idBackgroundSelect == element.id
                                          ? Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    width: 2,
                                                    color: MyColor.primary500),
                                                borderRadius:
                                                    BorderRadius.circular(12),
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
            Positioned.fill(
              child: state.status == UploadBackgroundStatus.loading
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
