import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/button_navbar.type.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/admin/layer_holding.dart';
import 'package:lapaz/presentation/cubit/listen.status.user.firebase.cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/widget/button_navbar.dart';

class NavBar extends StatelessWidget {
  final TypeNavBar typeNavBar;
  const NavBar({super.key, required this.typeNavBar});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        BlocBuilder<NavbarCubit, NavbarState>(
          buildWhen: (previous, current) =>
              previous.showNavBar != current.showNavBar,
          builder: (context, state) {
            return state.showNavBar
                ? Container(
                    height: 72.height,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      // color: Colors.white,
                      image: DecorationImage(
                          image: AssetImage(AssetPath().bgrNavBar),
                          fit: BoxFit.fill),
                    ),
                    child: Wrap(
                      children: [
                        SizedBox(
                          width: 24.width,
                        ),
                        NavBarButton(
                          typeNavBar: TypeNavBar.staffCall,
                          isSelected: typeNavBar == TypeNavBar.staffCall,
                          onTap: () {
                            context
                                .read<ListenStatusUserFirebaseCubit>()
                                .callHadGuest();
                            context.read<NavbarCubit>().changeIndexSelected(
                                indexSelected: TypeNavBar.staffCall);
                            context.showDialogAcceptOrNot(
                              title: StringContent.dialogCallStaffTitle.text,
                              content:
                                  StringContent.dialogCallStaffContent.text,
                              buttonCancel: StringContent.cancel.text,
                              buttonContent: StringContent.call.text,
                              canClickOutside: true,
                              onClick: () async{
                                context.read<LoadingCubit>().makeLoading(seconds: 10);
                                await context.read<AuthenticationRepository>().callStaff();
                                context.read<LoadingCubit>().makeNoneLoading();
                                context.read<NavbarCubit>().changeIndexSelected(
                                    indexSelected: TypeNavBar.none);
                                context.pop();
                              },
                              onCancel: () {
                                context.read<NavbarCubit>().changeIndexSelected(
                                    indexSelected: TypeNavBar.none);
                              },
                            );
                          },
                        ),
                        SizedBox(
                          width: 24.width,
                        ),
                        NavBarButton(
                          typeNavBar: TypeNavBar.message,
                          isSelected: typeNavBar == TypeNavBar.message,
                          onTap: () {
                            context
                                .read<ListenStatusUserFirebaseCubit>()
                                .callHadGuest();
                            context.read<NavbarCubit>().changeIndexSelected(
                                indexSelected: TypeNavBar.message);
                            context.read<NavbarCubit>().resetTimer();
                          },
                        ),
                        SizedBox(
                          width: 24.width,
                        ),
                        NavBarButton(
                          typeNavBar: TypeNavBar.order,
                          isSelected: typeNavBar == TypeNavBar.order,
                          onTap: () {
                            context
                                .read<ListenStatusUserFirebaseCubit>()
                                .callHadGuest();
                            context
                                .read<NavbarCubit>()
                                .changeOrderStack(showOrderStack: true);
                          },
                        ),
                        SizedBox(
                          width: 39.width,
                        )
                      ],
                    ),
                  )
                : const SizedBox();
          },
        ),
        const Spacer(),
        const LayerHolding()
      ],
    );
  }
}
