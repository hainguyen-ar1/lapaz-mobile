import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/data/model/enum/page_view.enum.dart';
import 'package:lapaz/presentation/call_page/center_view_call.dart';
import 'package:lapaz/presentation/chat/wrap_stack_message.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/widget/center_view_home_page.dart';
import 'package:lapaz/presentation/home_page/widget/navbar.dart';
import 'package:lapaz/presentation/private_page/center_view_private.dart';
import 'package:lapaz/presentation/share_widget/header_timer.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AssetPath().bgrSplash),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                BlocBuilder<NavbarCubit, NavbarState>(
                  buildWhen: (previous, current) =>
                      previous != current &&
                      previous.currentPageView != current.currentPageView,
                  builder: (context, state) {
                    return Column(
                      children: [
                        SizedBox(
                          height:
                              state.currentPageView == TypePageView.call.index
                                  ? 0
                                  : 60,
                        ),
                        Expanded(
                          child: WrapStackMessage(
                            child: PageView(
                              controller:
                                  context.read<NavbarCubit>().pageController,
                              // physics: const NeverScrollableScrollPhysics(),
                              children: const [
                                CenterViewHomePage(),
                                CenterViewCall(),
                                CenterViewPrivate(),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height:
                              state.currentPageView == TypePageView.call.index
                                  ? 0
                                  : 96,
                        )
                      ],
                    );
                  },
                ),
                Column(
                  children: [
                    BlocBuilder<NavbarCubit, NavbarState>(
                      buildWhen: (previous, current) =>
                          previous != current &&
                          previous.showNavBar != current.showNavBar,
                      builder: (context, state) {
                        return state.showNavBar
                            ? const HeaderAppbar()
                            : const SizedBox();
                      },
                    ),
                    const Spacer(),
                    BlocBuilder<NavbarCubit, NavbarState>(
                      buildWhen: (previous, current) =>
                          previous != current &&
                          previous.indexSelected != current.indexSelected,
                      builder: (context, state) {
                        return NavBar(
                          typeNavBar: state.indexSelected,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
