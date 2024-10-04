import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/qr/qr_code.label.dart';
import 'package:lapaz/presentation/qr/qr_scan_cubit/qr_scan_cubit.dart';
import 'package:lapaz/presentation/qr/simple_button.with_child.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScanView extends StatelessWidget {
  final bool outsideOrder;
  const QrScanView({super.key, required this.outsideOrder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocListener<QrScanCubit, QrScanState>(
        listenWhen: (previous, current) =>
            previous.idolCallSession != current.idolCallSession,
        listener: (context, state) {
          context.read<QrScanCubit>().stopListening();
          Navigator.pop(context);
        },
        child: Stack(
          children: [
            Row(children: [
              WrapDisableMultiClick(
                onTap: () {
                  context.read<QrScanCubit>().stopListening();
                  Navigator.pop(context);
                },
                child: Container(
                  height: double.infinity,
                  width: (MediaQuery.of(context).size.width - 384.width) / 2,
                  color: Colors.transparent,
                ),
              ),
              Container(
                height: MediaQuery.of(context).size.height - 48.height,
                width: 384.width,
                color: Colors.white,
                child: Column(
                  children: [
                    BlocBuilder<QrScanCubit, QrScanState>(
                      buildWhen: (previous, current) =>
                          previous.isQrMode != current.isQrMode,
                      builder: (context, state) {
                        return HeaderScan(isQrMode: state.isQrMode);
                      },
                    ),
                    BlocBuilder<QrScanCubit, QrScanState>(
                      buildWhen: (previous, current) =>
                          previous.orientation != current.orientation,
                      builder: (context, state) {
                        return SizedBox(
                          width: 384.width,
                          height: 384.width,
                          child: Transform.rotate(
                            angle: (state.orientation ==
                                    OrientationEnum.orientationLeft)
                                ? (pi / 2)
                                : (-pi / 2),
                            // angle: -pi / 2,
                            child: MobileScanner(
                              controller:
                                  context.read<QrScanCubit>().controller,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, child) {
                                return Container(
                                  height: 200.height,
                                  width: 200.width,
                                  color: Colors.red,
                                  child: const Text('error builder'),
                                );
                                // return ScannerErrorWidget(error: error);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        color: const Color(0xFFEBA400).withOpacity(0.2),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: BlocBuilder<QrScanCubit, QrScanState>(
                                    buildWhen: (previous, current) =>
                                        previous.zoomFactor !=
                                        current.zoomFactor,
                                    builder: (context, state) {
                                      return Slider(
                                        value: state.zoomFactor,
                                        activeColor: MyColor.primary500,
                                        onChanged: (value) {
                                          print('---value: $value');
                                          context
                                              .read<QrScanCubit>()
                                              .changeZoomFactor(
                                                  zoomFactor: value);
                                        },
                                        min: 0.0,
                                        max: 1.0,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                            QrCodeLabel(
                              outsideOrder: outsideOrder,
                              barcodes: context
                                  .read<QrScanCubit>()
                                  .controller
                                  .barcodes,
                              scanFailure: () {
                                context.showDialogVertical(
                                    title: StringContent.error.text,
                                    content: StringContent.scanFailureDes.text,
                                    iconTop: Image.asset(
                                      AssetPath().icFailure,
                                      width: 80.height,
                                      height: 80.height,
                                    ),
                                    buttonLv1: SimpleButton(
                                        type: TypeSimpButton.orange,
                                        content:
                                            '${StringContent.callStaff.text} ${StringContent.callStaff.us}',
                                        width: 312.width,
                                        height: 52.height,
                                        onTap: () async {
                                          context
                                              .read<LoadingCubit>()
                                              .makeLoading(seconds: 10);
                                          await context
                                              .read<AuthenticationRepository>()
                                              .callStaff();
                                          context
                                              .read<LoadingCubit>()
                                              .makeNoneLoading();
                                          context.pop();
                                        }),
                                    buttonLv2: SimpleButton(
                                        type: TypeSimpButton.grey,
                                        content: StringContent.cancel.text,
                                        width: 312.width,
                                        height: 52.height,
                                        onTap: () {
                                          context.pop();
                                        }),
                                    canClickOutside: true);
                              },
                            ),
                            Center(
                              child: Row(
                                children: [
                                  const Spacer(),
                                  SimpButtonWithChild(
                                    type: TypeSimpButton.grey,
                                    height: 52.height,
                                    onTap: () {
                                      context
                                          .read<QrScanCubit>()
                                          .stopListening();
                                      Navigator.pop(context);
                                    },
                                    width: 150.width,
                                    child: Text(
                                      StringContent.cancel.text,
                                      style: MyTextStyle.weight700With(
                                              size: 16, lineHeight: 23)
                                          .copyWith(color: MyColor.neutral700),
                                    ),
                                  ),
                                  const Spacer(),
                                  BlocBuilder<QrScanCubit, QrScanState>(
                                    buildWhen: (previous, current) =>
                                        previous.isQrMode != current.isQrMode,
                                    builder: (context, state) {
                                      return SimpButtonWithChild(
                                          type: TypeSimpButton.orange,
                                          onTap: () {
                                            context
                                                .read<QrScanCubit>()
                                                .changeModeScan();
                                          },
                                          height: 52.height,
                                          width: 150.width,
                                          child: state.isQrMode
                                              ? Text(StringContent.janBtn.text,
                                                  style:
                                                      MyTextStyle.weight700With(
                                                              size: 16,
                                                              lineHeight: 23)
                                                          .copyWith(
                                                              color:
                                                                  Colors.white))
                                              // ? SgPicture.asset(AssetPath().icJan)
                                              : Text(StringContent.qrBtn.text,
                                                  style: MyTextStyle
                                                          .weight700With(
                                                              size: 16,
                                                              lineHeight: 23)
                                                      .copyWith(
                                                          color: Colors.white))
                                          // : SvgPicture.asset(
                                          //     AssetPath().icQR,
                                          //     color: Colors.white,
                                          //   ),
                                          );
                                    },
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              WrapDisableMultiClick(
                onTap: () {
                  context.read<QrScanCubit>().stopListening();
                  Navigator.pop(context);
                },
                child: Container(
                  height: double.infinity,
                  width: (MediaQuery.of(context).size.width - 384.width) / 2,
                  color: Colors.transparent,
                ),
              ),
            ])
          ],
        ),
      ),
    );
  }
}

class HeaderScan extends StatelessWidget {
  final bool isQrMode;
  const HeaderScan({
    super.key,
    required this.isQrMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 144.height,
      width: double.infinity,
      color: const Color(0xFFEBA400).withOpacity(0.2),
      child: Column(
        children: [
          SizedBox(
            height: 25.height,
          ),
          SvgPicture.asset(
            isQrMode ? AssetPath().icQR : AssetPath().icJan,
            color: MyColor.primary500,
          ),
          SizedBox(
            height: 15.height,
          ),
          Text(
            isQrMode ? StringContent.scanQr.text : StringContent.scanJan.text,
            style: MyTextStyle.weight500With(
                    size: 20.height, lineHeight: 24.height)
                .copyWith(color: Colors.black),
          ),
          SizedBox(
            height: 17.height,
          ),
          Text(
            isQrMode
                ? StringContent.scanQrDescript.text
                : StringContent.scanJanDescript.text,
            textAlign: TextAlign.center,
            style: MyTextStyle.weight500With(
                    size: 14.height, lineHeight: 18.height)
                .copyWith(color: MyColor.neutral500),
          )
        ],
      ),
    );
  }
}
