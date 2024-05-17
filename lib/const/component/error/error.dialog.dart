import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/dialog/my.dialog.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/gradient/my.gradient.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ErrorDialog extends StatefulWidget {
  final String? messageError;
  const ErrorDialog({super.key, this.messageError});

  @override
  State<ErrorDialog> createState() => _ErrorDialogState();
}

class _ErrorDialogState extends State<ErrorDialog> {
  @override
  void deactivate() {
    super.deactivate();
    context.read<ErrorCubit>().closeDialog();
  }

  @override
  Widget build(BuildContext context) {
    return MyDialog(
      onClickOutSide: () {
        // context.read<ErrorCubit>().closeDialog();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.messageError ?? "エラーが発生しました。もう一度お試しください。",
            style:
                MyTextStyle.body1.copyWith(color: Colors.black, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Center(
            child: WrapDisableMultiClick(
                onTap: () {
                  context.pop();
                },
                child: Container(
                  width: 120,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: MyGradient.gradientMain,
                      borderRadius: BorderRadius.circular(10)),
                  child:
                      const Text('OK', style: TextStyle(color: Colors.white)),
                )),
          ),
        ],
      ),
    );
  }
}
