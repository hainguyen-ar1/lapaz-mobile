// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/repositories/tablet_chat_repo.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:lapaz/presentation/splash/authentication/authentication_cubit/authentication_cubit.dart';
import 'package:lapaz/presentation/splash/splash.bloc.dart';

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
            onTap: () async {
              context.read<LoadingCubit>().makeLoading(seconds: 10);
              await context.read<TabletChatRepo>().cleanTable();
              context.read<TabletConversationCubit>().cleanMessageLocal();
              context.read<LoadingCubit>().makeNoneLoading();
              context.pop();
            },
            type: TypeSimpButton.orange,
            content: StringContent.completeTable.text,
            width: 312,
            height: 52),
        buttonLv2: SimpleButton(
            onTap: () async {
              context.read<LoadingCubit>().makeLoading(seconds: 10);
              await context.read<TabletConversationCubit>().cleanMessage();
              context.read<LoadingCubit>().makeNoneLoading();
              context.pop();
              context.read<NavbarCubit>().closeMessage();
            },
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
              context.read<SplashBloc>().reInitialStateDownload();
              context.read<AuthenticationCubit>().onLogoutRequested();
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
