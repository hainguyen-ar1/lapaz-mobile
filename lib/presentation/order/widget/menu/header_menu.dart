import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/qr/qr_scan.view.dart';
import 'package:lapaz/presentation/qr/qr_scan_cubit/qr_scan_cubit.dart';

class HeaderMenu extends StatelessWidget {
  const HeaderMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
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
              height: 60,
              child: Row(
                children: [
                  const SizedBox(
                    width: 24,
                  ),
                  SvgPicture.asset(AssetPath().icBack),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    StringContent.order.text,
                    style: MyTextStyle.weight500With(size: 16, lineHeight: 20)
                        .copyWith(color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 40,
            width: 280,
            child: TextField(
              textAlign: TextAlign.start,
              decoration: InputDecoration(
                hintText: 'Search',
                alignLabelWithHint: true,
                hintStyle: MyTextStyle.weight400With(size: 14, lineHeight: 18)
                    .copyWith(color: MyColor.neutral400),
                prefixIcon: SizedBox(
                  height: 20,
                  width: 20,
                  child: SvgPicture.asset(
                    AssetPath().icSearch,
                    width: 20,
                    height: 20,
                    fit: BoxFit.scaleDown,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    width: 1,
                    color: MyColor.neutral200,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 20),
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          WrapDisableMultiClick(
            onTap: () {
              showDialog(
                  context: context,
                  builder: (context) => BlocProvider(
                        create: (context) => QrScanCubit(),
                        // child: const BarcodeScannerWithZoom(),
                        child: const QrScanView(),
                      ));
              // builder: (context) => const BarcodeScannerWithZoom());
            },
            child: Container(
              height: 40,
              width: 64,
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xFFDDDDE3),
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: SvgPicture.asset(AssetPath().icQR),
              ),
            ),
          ),
          const SizedBox(
            width: 24,
          )
        ],
      ),
    );
  }
}
