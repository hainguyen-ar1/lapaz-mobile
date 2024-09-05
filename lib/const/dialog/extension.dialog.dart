import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/gradient/gradient.text.dart';
import 'package:lapaz/const/style/gradient/my.gradient.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

extension ExtensionDialog on BuildContext {
  Future showLoadingDialog(
      {required Function(BuildContext context) callback}) async {
    AlertDialog alert = AlertDialog(
      backgroundColor: Colors.transparent,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 50,
            height: 50,
            child: Image.asset(AssetPath().logoLapaz),
          ),
          Row(
            children: [
              const CircularProgressIndicator(),
              Container(
                  margin: const EdgeInsets.only(left: 7),
                  child: const Text("Loading...")),
            ],
          ),
        ],
      ),
    );

    callback.call(this);
    return await showDialog(
      barrierDismissible: false,
      context: this,
      barrierColor: Colors.transparent,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  Future showDialogVertical({
    required String title,
    required String content,
    Widget? iconTop,
    Widget? buttonLv1,
    Widget? buttonLv2,
    Widget? buttonLv3,
    VoidCallback? onTapLv1,
    VoidCallback? onTapLv2,
    VoidCallback? onTapLv3,
    VoidCallback? onPopScope,
    bool? canClickOutside,
  }) async {
    await showDialog(
      context: this,
      barrierDismissible: canClickOutside ?? false,
      builder: (context) {
        return PopScope(
          canPop: true,
          child: Center(
            child: Container(
              width: 360.width,
              // height: 206,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32.height)),
              padding: EdgeInsets.symmetric(
                  horizontal: 24.width, vertical: 32.height),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (iconTop != null) ? 32.height : 0),
                    child: iconTop ?? const SizedBox(),
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: MyTextStyle.weight500With(
                            size: 20.height, lineHeight: 24.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  SizedBox(
                    height: 32.height,
                  ),
                  Text(content,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.weight400With(
                              size: 14.height, lineHeight: 18.height)
                          .copyWith(color: MyColor.neutral500)),
                  SizedBox(
                    height: 32.height,
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (buttonLv1 != null) ? 16.height : 0),
                    child: GestureDetector(
                      onTap: () {
                        onTapLv1?.call();
                      },
                      child: buttonLv1 ?? const SizedBox(),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (buttonLv2 != null) ? 16.height : 0),
                    child: GestureDetector(
                      onTap: () {
                        onTapLv2?.call();
                      },
                      child: buttonLv2 ?? const SizedBox(),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      onTapLv3?.call();
                    },
                    child: buttonLv3 ?? const SizedBox(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future showDialogVerticalPayment({
    required String title,
    required String content,
    Widget? iconTop,
    Widget? buttonLv1,
    Widget? buttonLv2,
    Widget? buttonLv3,
    VoidCallback? onTapLv1,
    VoidCallback? onTapLv2,
    VoidCallback? onTapLv3,
    VoidCallback? onPopScope,
    bool? canClickOutside,
    BuildContext? context,
  }) async {
    await showDialog(
      context: this,
      barrierDismissible: canClickOutside ?? false,
      builder: (context) {
        return PopScope(
          canPop: true,
          onPopInvoked: (didPop) {
            onPopScope?.call();
          },
          child: Center(
            child: Container(
              width: 360.width,
              // height: 206,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32.height)),
              padding: EdgeInsets.symmetric(
                  horizontal: 24.width, vertical: 32.height),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (iconTop != null) ? 32.height : 0),
                    child: iconTop ?? const SizedBox(),
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: MyTextStyle.weight500With(
                            size: 20.height, lineHeight: 24.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  SizedBox(
                    height: 32.height,
                  ),
                  Text(content,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.weight400With(
                              size: 14.height, lineHeight: 18.height)
                          .copyWith(color: MyColor.neutral500)),
                  SizedBox(
                    height: 32.height,
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (buttonLv1 != null) ? 16.height : 0),
                    child: GestureDetector(
                      onTap: () {
                        onTapLv1?.call();
                      },
                      child: buttonLv1 ?? const SizedBox(),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (buttonLv2 != null) ? 16.height : 0),
                    child: GestureDetector(
                      onTap: () {
                        onTapLv2?.call();
                      },
                      child: buttonLv2 ?? const SizedBox(),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      onTapLv3?.call();
                    },
                    child: buttonLv3 ?? const SizedBox(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future showDialogAcceptOrNot(
      {required String title,
      required String content,
      required Function() onClick,
      required Function() onCancel,
      String? buttonContent,
      bool? canClickOutside,
      String? buttonCancel}) async {
    await showDialog(
      context: this,
      barrierDismissible: canClickOutside ?? false,
      builder: (context) {
        return Center(
          child: WrapDisableMultiClick(
            onTap: () {},
            child: Container(
              width: 360,
              // height: 206,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(32)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style:
                        MyTextStyle.weight500With(size: 20, lineHeight: 24 / 20)
                            .copyWith(color: MyColor.neutral900),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Text(content,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.weight400With(
                              size: 14, lineHeight: 18 / 14)
                          .copyWith(color: MyColor.neutral500)),
                  const SizedBox(
                    height: 32,
                  ),
                  // ButtonNoneAnimate(
                  //     onTap: onClick, buttonContent: buttonContent),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SimpleButton(
                        type: TypeSimpButton.grey,
                        content: buttonCancel ?? 'cancel',
                        width: 148,
                        height: 52,
                        textStyle: MyTextStyle.weight700With(
                                size: 16, lineHeight: 24 / 16)
                            .copyWith(color: MyColor.neutral700),
                        onTap: () {
                          pop();
                          onCancel();
                        },
                      ),
                      const Spacer(),
                      SimpleButton(
                        type: TypeSimpButton.orange,
                        content: buttonContent ?? 'next',
                        width: 148,
                        height: 52,
                        textStyle: MyTextStyle.weight700With(
                                size: 16, lineHeight: 24 / 16)
                            .copyWith(color: Colors.white),
                        onTap: onClick,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future showErrorDialog({
    required String title,
    required String content,
    bool? canClickOutside,
  }) async {
    await showDialog(
      context: this,
      barrierDismissible: canClickOutside ?? false,
      builder: (context) {
        return Center(
          child: Material(
            textStyle: const TextStyle(fontFamily: 'NotoSansJP'),
            color: Colors.transparent,
            child: GestureDetector(
              onTap: () {
                context.pop();
              },
              child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {},
                  child: Container(
                      width: MediaQuery.of(context).size.width * 300 / 375,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: GradientText(
                            title,
                            style: MyTextStyle.heading4,
                            gradient: MyGradient.gradientMain,
                          ),
                        ),
                        Text(content,
                            textAlign: TextAlign.center,
                            style: MyTextStyle.body1),
                        const SizedBox(
                          height: 16,
                        ),
                        SimpleButton(
                            type: TypeSimpButton.red,
                            content: 'OK',
                            width: 192.width,
                            height: 52.height,
                            onTap: () {
                              context.pop();
                            })
                      ]))),
            ),
          ),
        );
      },
    );
  }

  void showSnackBar({required String content}) {
    final snackBar = SnackBar(
      content: Text(content),
      duration: const Duration(seconds: 2),
      action: SnackBarAction(
        label: 'OK',
        onPressed: () {
          // Xử lý khi nhấn vào nút "Undo"
        },
      ),
    );

    // Hiển thị SnackBar
    ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }
}
