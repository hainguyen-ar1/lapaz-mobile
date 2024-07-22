import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/enum/button_navbar.type.dart';
import 'package:lapaz/data/model/enum/page_view.enum.dart';

part 'navbar_state.dart';

class NavbarCubit extends Cubit<NavbarState> {
  final PageController pageController = PageController();
  NavbarCubit()
      : super(NavbarState(
          indexSelected: TypeNavBar.none,
          showMessagePopup: false,
          currentPageView: TypePageView.home.index,
          showOrderStack: false,
          showNavBar: true,
        ));
  changeIndexSelected({required TypeNavBar indexSelected}) {
    emit(
      state.copyWith(
        indexSelected: indexSelected,
        showMessagePopup: indexSelected == TypeNavBar.message,
      ),
    );
  }

  closeMessage() {
    emit(state.copyWith(
      showMessagePopup: false,
      indexSelected: TypeNavBar.none,
    ));
  }

  changePageView({required PageViewType type}) {
    var index = type.index;
    if ((index - state.currentPageView).abs() == 1) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutExpo);
    } else {
      pageController.jumpToPage(index);
    }
    emit(state.copyWith(currentPageView: index));
  }

  touchShowNavBar() {
    emit(state.copyWith(showNavBar: !state.showNavBar));
  }

  resetShowNavBar() {
    emit(state.copyWith(showNavBar: true));
  }

  changeOrderStack({required bool showOrderStack}) {
    emit(state.copyWith(showOrderStack: showOrderStack));
  }
}

enum PageViewType { home, call, private }
