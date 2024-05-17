import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/enum/button_navbar.type.dart';

part 'navbar_state.dart';

class NavbarCubit extends Cubit<NavbarState> {
  final PageController pageController = PageController();
  NavbarCubit()
      : super(const NavbarState(
          indexSelected: TypeNavBar.home,
          showMessagePopup: false,
          currentPageView: 1,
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
      indexSelected: TypeNavBar.home,
    ));
  }

  changePageView({required int index}) {
    if ((index - state.currentPageView).abs() == 1) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutExpo);
    } else {
      pageController.jumpToPage(index);
    }
    emit(state.copyWith(currentPageView: index));
  }
}
