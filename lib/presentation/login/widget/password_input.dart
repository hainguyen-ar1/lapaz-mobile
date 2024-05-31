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
        style: MyTextStyle.weight400With(
                size: 16.0.toSizeHeight,
                lineHeight: 20.0.toSizeHeight)
            .copyWith(color: MyColor.neutral200),
        obscureText: true,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          hintText: hintText,
          
          hintStyle: MyTextStyle.weight400With(
                  size: 16.0.toSizeHeight,
                  lineHeight: 20.0.toSizeHeight)
              .copyWith(color: MyColor.neutral200),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0.toSizeWidth),
          ),
          isCollapsed: true,
          contentPadding: EdgeInsets.symmetric(
              vertical: 16.0.toSizeHeight, horizontal: 16.0.toSizeWidth),
        ));
  }
}
