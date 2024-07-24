import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/qr/qr_code.label.dart';
import 'package:lapaz/presentation/qr/qr_scan_cubit/qr_scan_cubit.dart';
import 'package:lapaz/presentation/qr/simple_button.with_child.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScanView extends StatelessWidget {
  const QrScanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Row(children: [
            WrapDisableMultiClick(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: double.infinity,
                width: (MediaQuery.of(context).size.width - 384) / 2,
                color: Colors.transparent,
              ),
            ),
            Container(
              height: MediaQuery.of(context).size.height - 48,
              width: 384,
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
                  Expanded(
                      child: Center(
                    child: MobileScanner(
                      controller: context.read<QrScanCubit>().controller,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, child) {
                        return Container(
                          height: 200,
                          width: 200,
                          color: Colors.red,
                          child: const Text('error builder'),
                        );
                        // return ScannerErrorWidget(error: error);
                      },
                    ),
                  )),
                  Container(
                    height: 170,
                    width: double.infinity,
                    color: const Color(0xFFEBA400).withOpacity(0.2),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: BlocBuilder<QrScanCubit, QrScanState>(
                                buildWhen: (previous, current) =>
                                    previous.zoomFactor != current.zoomFactor,
                                builder: (context, state) {
                                  return Slider(
                                    value: state.zoomFactor,
                                    activeColor: MyColor.primary500,
                                    onChanged: (value) {
                                      print('---value: $value');
                                      context
                                          .read<QrScanCubit>()
                                          .changeZoomFactor(zoomFactor: value);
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
                            barcodes: context
                                .read<QrScanCubit>()
                                .controller
                                .barcodes),
                        Center(
                          child: Row(
                            children: [
                              const Spacer(),
                              SimpButtonWithChild(
                                type: TypeSimpButton.grey,
                                height: 52,
                                onTap: () => Navigator.pop(context),
                                width: 150,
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
                                    height: 52,
                                    width: 150,
                                    child: state.isQrMode
                                        ? SvgPicture.asset(AssetPath().icJan)
                                        : SvgPicture.asset(
                                            AssetPath().icQR,
                                            color: Colors.white,
                                          ),
                                  );
                                },
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            WrapDisableMultiClick(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: double.infinity,
                width: (MediaQuery.of(context).size.width - 384) / 2,
                color: Colors.transparent,
              ),
            ),
          ])
        ],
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
      height: 144,
      width: double.infinity,
      color: const Color(0xFFEBA400).withOpacity(0.2),
      child: Column(
        children: [
          const SizedBox(
            height: 25,
          ),
          SvgPicture.asset(
            isQrMode ? AssetPath().icQR : AssetPath().icJan,
            color: MyColor.primary500,
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            isQrMode ? StringContent.scanQr.text : StringContent.scanJan.text,
            style: MyTextStyle.weight500With(size: 20, lineHeight: 24)
                .copyWith(color: Colors.black),
          ),
          const SizedBox(
            height: 17,
          ),
          Text(
            isQrMode
                ? StringContent.scanQrDescript.text
                : StringContent.scanJanDescript.text,
            style: MyTextStyle.weight500With(size: 14, lineHeight: 18)
                .copyWith(color: MyColor.neutral500),
          )
        ],
      ),
    );
  }
}
