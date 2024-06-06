import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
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
        style: MyTextStyle.weight400With(
                size: 16.0.toSizeHeight, lineHeight: 20.0.toSizeHeight)
            // .copyWith(color: Colors.green),
            .copyWith(color: MyColor.neutral200),
        decoration: InputDecoration(
          hintText: hintText,
          isDense: true,
          hintStyle: MyTextStyle.weight400With(
                  size: 16.0.toSizeHeight, lineHeight: 20.0.toSizeHeight)
              // .copyWith(color: Colors.red),
              .copyWith(color: MyColor.neutral400),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0.toSizeWidth),
            borderSide: BorderSide(
              color: MyColor.neutral400, width: 1.0.toSizeHeight,
              // width: 1.0.toSizeWidth,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0.toSizeWidth),
            borderSide: BorderSide(
              color: MyColor.neutral400, width: 1.0.toSizeHeight,
              // width: 1.0.toSizeWidth,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0.toSizeWidth),
            borderSide: BorderSide(
              color: MyColor.neutral400, width: 1.0.toSizeHeight,
              // width: 1.0.toSizeWidth,
            ),
          ),
          // focusedBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(25.0),
          //   borderSide: BorderSide(
          //     color: Colors.blue,
          //   ),
          // ),
          // enabledBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(25.0),
          //   borderSide: BorderSide(
          //     color: Colors.red,
          //     width: 2.0,
          //   ),
          // ),
          isCollapsed: true,
          contentPadding: EdgeInsets.symmetric(
              vertical: 16.0.toSizeHeight, horizontal: 16.0.toSizeWidth),
        ));
  }
}
