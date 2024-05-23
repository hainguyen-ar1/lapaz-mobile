import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/button.dart/button_non_animate.dart';
import 'package:lapaz/const/strings/string.asset.dart';
import 'package:lapaz/const/style/gradient/gradient.text.dart';
import 'package:lapaz/const/style/gradient/my.gradient.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class DialogShowInfo extends StatelessWidget {
  const DialogShowInfo(
      {super.key, this.title, required this.content, required this.onAccept});
  final String? title;
  final String content;
  final Function() onAccept;

  @override
  Widget build(BuildContext context) {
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    title != null
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: GradientText(
                              title!,
                              style: MyTextStyle.heading4,
                              gradient: MyGradient.gradientMain,
                            ),
                          )
                        : const SizedBox.shrink(),
                    Text(content,
                        textAlign: TextAlign.center, style: MyTextStyle.body1),
                    const SizedBox(
                      height: 16,
                    ),
                    ButtonNoneAnimate(
                        onTap: () {
                          context.pop();
                          onAccept();
                        },
                        border: const Border(),
                        buttonContent: MyString.acceptButton),
                  ]))),
        ),
      ),
    );
  }
}
