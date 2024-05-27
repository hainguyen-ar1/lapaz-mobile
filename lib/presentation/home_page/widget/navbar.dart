import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/button_navbar.type.dart';
import 'package:lapaz/presentation/admin/layer_holding.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/widget/button_navbar.dart';
import 'package:lapaz/router/router.main.dart';
import 'package:lapaz/router/router.path.dart';

class NavBar extends StatelessWidget {
  final TypeNavBar typeNavBar;
  const NavBar({super.key, required this.typeNavBar});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 96,
          width: MediaQuery.of(context).size.width * 0.72,
          // width: 816,
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AssetPath().bgrNavBar), fit: BoxFit.cover),
          ),
          child: Row(
            children: [
              const SizedBox(
                width: 24,
              ),
              NavBarButton(
                typeNavBar: TypeNavBar.home,
                isSelected: typeNavBar == TypeNavBar.home,
                onTap: () {
                  context.popUntilPath(MainRouterPath.routerHomePage);
                  context
                      .read<NavbarCubit>()
                      .changeIndexSelected(indexSelected: TypeNavBar.home);
                },
              ),
              const SizedBox(
                width: 16,
              ),
              NavBarButton(
                typeNavBar: TypeNavBar.staffCall,
                isSelected: typeNavBar == TypeNavBar.staffCall,
                onTap: () {
                  context
                      .read<NavbarCubit>()
                      .changeIndexSelected(indexSelected: TypeNavBar.staffCall);
                  context.showDialogAcceptOrNot(
                      title: StringContent.dialogCallStaffTitle.text,
                      content: StringContent.dialogCallStaffContent.text,
                      buttonCancel: StringContent.cancel.text,
                      buttonContent: StringContent.call.text,
                      canClickOutside: true,
                      onClick: () {
                        print('---call stafff');
                      });
                },
              ),
              const SizedBox(
                width: 16,
              ),
              NavBarButton(
                typeNavBar: TypeNavBar.message,
                isSelected: typeNavBar == TypeNavBar.message,
                onTap: () {
                  context
                      .read<NavbarCubit>()
                      .changeIndexSelected(indexSelected: TypeNavBar.message);
                  context.push(MainRouterPath.routerOrderPage);
                },
              ),
              const SizedBox(
                width: 16,
              ),
              NavBarButton(
                typeNavBar: TypeNavBar.order,
                isSelected: typeNavBar == TypeNavBar.order,
                onTap: () {
                  context
                      .read<NavbarCubit>()
                      .changeIndexSelected(indexSelected: TypeNavBar.order);
                  context.push(MainRouterPath.routerOrderPage);
                },
              ),
            ],
          ),
        ),
        const Spacer(),
        const LayerHolding()
      ],
    );
  }
}
