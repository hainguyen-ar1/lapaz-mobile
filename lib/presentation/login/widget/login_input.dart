import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class LoginInput extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  const LoginInput(
      {super.key, required this.controller, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: controller,
        decoration: InputDecoration(
          // labelText: 'Email',
          hintText: hintText,
          hintStyle: MyTextStyle.weight400With(size: 16, lineHeight: 20 / 16)
              .copyWith(color: MyColor.neutral200),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ));
  }
}
