import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/login/login_cubit/login_cubit.dart';

class PasswordInput extends StatelessWidget {
  final String hintText;
  const PasswordInput({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        onChanged: (value) {
          context.read<LoginCubit>().changePassword(value);
        },
        style: MyTextStyle.weight400With(size: 16.height, lineHeight: 20.height)
            .copyWith(color: MyColor.neutral200),
        obscureText: true,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          hintText: hintText,

          hintStyle:
              MyTextStyle.weight400With(size: 16.height, lineHeight: 20.height)
                  .copyWith(color: MyColor.neutral200),
          // border: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(16.width),
          // ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.width),
            borderSide: BorderSide(
              color: MyColor.neutral400, width: 1.height,
              // width: 1.width,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.width),
            borderSide: BorderSide(
              color: MyColor.neutral400, width: 1.height,
              // width: 1.width,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.width),
            borderSide: BorderSide(
              color: MyColor.neutral400, width: 1.height,
              // width: 1.width,
            ),
          ),
          isCollapsed: true,
          contentPadding:
              EdgeInsets.symmetric(vertical: 16.height, horizontal: 16.width),
        ));
  }
}
