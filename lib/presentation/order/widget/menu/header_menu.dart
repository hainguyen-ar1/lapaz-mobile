import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/cubit/firebase_single_cubit/firebase_single_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/time_call_cubit/time_call_cubit.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/qr/qr_scan.view.dart';
import 'package:lapaz/presentation/qr/qr_scan_cubit/qr_scan_cubit.dart';

class HeaderMenu extends StatelessWidget {
  const HeaderMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.height,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context
                  .read<NavbarCubit>()
                  .changeOrderStack(showOrderStack: false);
            },
            child: Container(
              color: Colors.transparent,
              height: 60.height,
              child: Row(
                children: [
                  SizedBox(
                    width: 24.width,
                  ),
                  SvgPicture.asset(AssetPath().icBack),
                  SizedBox(
                    width: 8.width,
                  ),
                  Text(
                    StringContent.order.text,
                    style: MyTextStyle.weight500With(
                            size: 16.height, lineHeight: 20.height)
                        .copyWith(color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 24.width,
          ),
          const TimeCallWidget(),
          const Spacer(),
          SizedBox(
            height: 40.height,
            width: 320.width,
            child: TextField(
              textAlign: TextAlign.start,
              controller: context.read<ReceptionCubit>().textController,
              focusNode: context.read<ReceptionCubit>().focusNode,
              decoration: InputDecoration(
                hintText: 'Search',
                alignLabelWithHint: true,
                hintStyle: MyTextStyle.weight400With(
                        size: 14.height, lineHeight: 18.height)
                    .copyWith(color: MyColor.neutral400),
                prefixIcon: SizedBox(
                  height: 20.height,
                  width: 20.height,
                  child: SvgPicture.asset(
                    AssetPath().icSearch,
                    width: 20.width,
                    height: 20.height,
                    fit: BoxFit.scaleDown,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.height),
                  borderSide: BorderSide(
                    width: 1.width,
                    color: MyColor.neutral200,
                  ),
                ),
                // contentPadding: EdgeInsets.symmetric(vertical: 20.height),
              ),
            ),
          ),
          SizedBox(
            width: 16.width,
          ),
          WrapDisableMultiClick(
            onTap: () {
              var receptionCubit = context.read<ReceptionCubit>();
              showDialog(
                  context: context,
                  builder: (context) => MultiBlocProvider(
                        providers: [
                          BlocProvider(
                            lazy: false,
                            create: (context) => QrScanCubit(
                              idolCallSessionStream: context
                                  .read<FirebaseSingleCubit>()
                                  .idolCallSessionStream,
                              callBackPopQr: () {
                                // Navigator.pop(context);
                              },
                            ),
                          ),
                          BlocProvider.value(value: receptionCubit),
                        ],
                        // child: const BarcodeScannerWithZoom(),
                        child: const QrScanView(
                          outsideOrder: false,
                        ),
                      ));
              // builder: (context) => const BarcodeScannerWithZoom());
            },
            child: Container(
              height: 40.height,
              width: 64.width,
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xFFDDDDE3),
                ),
                borderRadius: BorderRadius.circular(16.height),
              ),
              child: Center(
                child: SvgPicture.asset(AssetPath().icQR),
              ),
            ),
          ),
          SizedBox(
            width: 24.width,
          )
        ],
      ),
    );
  }
}

class TimeCallWidget extends StatelessWidget {
  const TimeCallWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimeCallCubit, TimeCallState>(
      buildWhen: (previous, current) =>
          previous.time != current.time || previous.inCall != current.inCall,
      builder: (context, state) {
        return state.inCall
            ? Container(
                // width: 85.width,
                height: 28.height,
                decoration: BoxDecoration(
                  color: MyColor.primary50,
                  border: Border.all(
                    color: MyColor.primary500,
                  ),
                  borderRadius: BorderRadius.circular(28.height),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 3.width, right: 8.width),
                      child: Image.asset(
                        AssetPath().avtCallTime,
                        width: 20.height,
                        height: 20.height,
                      ),
                    ),
                    Center(
                      child: Text(
                        state.time,
                        style: MyTextStyle.weight400With(
                                size: 14.height, lineHeight: 18.height)
                            .copyWith(color: MyColor.primary500),
                      ),
                    ),
                    SizedBox(
                      width: 8.width,
                    )
                  ],
                ),
              )
            : const SizedBox();
      },
    );
  }
}
