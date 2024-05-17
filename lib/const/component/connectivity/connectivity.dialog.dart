import 'package:flutter/material.dart';
import 'package:lapaz/const/assets/image.asset.dart';
import 'package:lapaz/const/dialog/my.dialog.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.asset.dart';
import 'package:lapaz/const/style/gradient/my.gradient.dart';
import 'package:lapaz/const/style/size.const.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ConnectivityDialog extends StatefulWidget {
  const ConnectivityDialog({super.key});

  @override
  State<ConnectivityDialog> createState() => _ConnectivityDialogState();
}

class _ConnectivityDialogState extends State<ConnectivityDialog> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeConst.sizeHeight(context: context),
      width: SizeConst.sizeWidth(context: context),
      color: Colors.transparent,
      child: MyDialog(
        onClickOutSide: () {
          // context.read<ConnectivityCubit>().closePopup();
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
                width: 150,
                height: 100,
                child: Image.asset(MyImageAsset.iconNoInternet)),
            const SizedBox(height: 10),
            Text(
              MyString.noInternet,
              style: MyTextStyle.title1.copyWith(
                  color: Colors.black,
                  fontSize: 25,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            Center(
              child: WrapDisableMultiClick(
                onTap: () {},
                child: Container(
                  width: 120,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: MyGradient.gradientMain,
                      borderRadius: BorderRadius.circular(10)),
                  child: const Text(MyString.ok,
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
