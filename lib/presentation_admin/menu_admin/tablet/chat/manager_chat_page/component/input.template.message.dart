import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class InputTeamplateMessage extends StatelessWidget {
  final TextEditingController controller;
  final int? maxLines;
  final String? title;
  const InputTeamplateMessage(
      {super.key, required this.controller, this.maxLines, this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        (title != null)
            ? Expanded(
              flex: 2,
              child: Text(
                  title ?? "",
                  style: MyTextStyle.weight700With(
                      size: 14.height, lineHeight: 23.height).copyWith(color: Colors.black),
                ),
            )
            : const SizedBox.shrink(),
        Expanded(
          flex: 5,
          child: TextFormField(
            controller: controller,
            maxLines: maxLines,
            minLines: 1,
            decoration: InputDecoration(
              hintText: StringContent.hintTextTemplate.text,
              hintStyle: MyTextStyle.weight500With(size: 14, lineHeight: 18)
                  .copyWith(color: MyColor.neutral400),
              filled: true,
              fillColor: Colors.white,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.height),
                borderSide: const BorderSide(
                  color: MyColor.neutral400,
                  width: 1,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.height),
                borderSide: const BorderSide(
                  color: MyColor.neutral400,
                  width: 1,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.height),
                borderSide: const BorderSide(
                  color: MyColor.neutral400,
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
