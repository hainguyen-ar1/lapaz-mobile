import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.asset.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/icon_menu.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class LeftMenuKitchen extends StatelessWidget {
  const LeftMenuKitchen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
        buildWhen: (previous, current) =>
            previous.typeSelected != current.typeSelected,
        builder: (context, state) {
          return Column(
            children: [
              Container(
                height: 72,
                width: 72,
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: MyColor.neutral100),
                  ),
                ),
                child: Image.asset(
                  AssetPath().logoLapaz,
                  height: 24,
                  width: 39,
                ),
              ),
              WrapDisableMultiClick(
                onTap: () async {
                  await launchUrl(Uri.parse('/kitchen/orders'));
                },
                child: IconMenuKitchen(
                  typeSelect: IconLeftMenuKitchenType.chat,
                  type: IconLeftMenuKitchenType.order,
                  onTapOutSide: () async {
                    await launchUrl(Uri.parse('/kitchen/orders'));
                  },
                ),
              ),
              IconMenuKitchen(
                typeSelect: IconLeftMenuKitchenType.chat,
                // typeSelect: state.typeSelected,
                type: IconLeftMenuKitchenType.chat,
                onTapOutSide: () {},
              ),
              const Spacer(),
              Container(
                margin: const EdgeInsets.only(bottom: 12, top: 12),
                child: WrapDisableMultiClick(
                  onTap: () {
                    context.showDialogAcceptOrNot(
                      title: StringContent.logout.text,
                      content: StringContent.confirmLogout.text,
                      buttonContent: MyString.settingsLogout,
                      buttonCancel: StringContent.cancel.text,
                      onClick: () {
                        context.read<AuthenticationRepository>().logOut();
                      },
                      onCancel: () {},
                    );
                  },
                  child: SvgPicture.asset(
                    AssetPath().icLogout,
                    width: 24,
                    height: 24,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
