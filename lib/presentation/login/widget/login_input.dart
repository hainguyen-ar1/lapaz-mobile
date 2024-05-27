import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/login/login_cubit/login_cubit.dart';

class LoginInput extends StatelessWidget {
  final String hintText;
  const LoginInput({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        onChanged: (value) {
          context.read<LoginCubit>().changeUserName(value);
        },
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: MyTextStyle.weight400With(size: 16, lineHeight: 20 / 16)
              .copyWith(color: MyColor.neutral200),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ));
  }
}
