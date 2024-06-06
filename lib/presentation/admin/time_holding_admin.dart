import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';

class TimerHoldingAdmin {
  static Timer? timer;

  static startOperation({required BuildContext context}) {
    timer = Timer(const Duration(milliseconds: 2000), () {
      print('---data push to AdminPage');
      context.showDialogVertical(
        canClickOutside: true,
        title: StringContent.staffOnly.text,
        content: StringContent.nextStep.text,
        buttonLv1: SimpleButton(
            onTap: () => print('---buttonLv1'),
            type: TypeSimpButton.orange,
            content: StringContent.completeTable.text,
            width: 312,
            height: 52),
        buttonLv2: SimpleButton(
            onTap: () => print('---buttonLv2'),
            type: TypeSimpButton.orange2,
            content: StringContent.delChat.text,
            width: 312,
            height: 52),
        buttonLv3: Container(
          height: 24,
          width: 244,
          alignment: Alignment.center,
          color: Colors.transparent,
          child: Text(
            StringContent.logout.text,
            style: MyTextStyle.weight700With(size: 16, lineHeight: 24 / 16)
                .copyWith(color: MyColor.error500),
          ),
        ),
        onTapLv3: () {
          context.pop();
          context.showDialogAcceptOrNot(
            title: StringContent.logout.text,
            content: StringContent.confirmLogout.text,
            buttonContent: StringContent.logout.text,
            buttonCancel: StringContent.no.text,
            onClick: () {
              context
                  .read<AuthenticationBloc>()
                  .add(const AuthenticationLogoutRequested());
            },
            onCancel: () {},
          );
        },
      );

      // context.push(MainRouterPath.adminPasscodePage, extra: eventId);
    });
  }

  static stopTimer() {
    timer?.cancel();
  }
}
