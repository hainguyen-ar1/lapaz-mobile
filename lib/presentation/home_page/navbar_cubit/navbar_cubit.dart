import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/model/enum/button_navbar.type.dart';
import 'package:lapaz/data/model/enum/page_view.enum.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:rxdart/rxdart.dart';

part 'navbar_state.dart';

class NavbarCubit extends Cubit<NavbarState> {
  late PageController pageController;
  late Timer _timer;
  int timeShowPopupMessage = 60;
  int timeCounter = 0;
  bool isFirst = true;
  final ValueStream<StatusIdolType> idolCallSessionStream;
  final UserRepository userRepository;
  NavbarCubit(
      {required this.idolCallSessionStream, required this.userRepository})
      : super(NavbarState(
          indexSelected: TypeNavBar.none,
          showMessagePopup: false,
          currentPageView: TypePageView.home.index,
          showOrderStack: false,
          showNavBar: true,
          callFromIdol: false,
        )) {
    idolCallSessionStream.listen((event) {
      print('---catch idolCallSessionStream: $event');
      changeOrderStack(showOrderStack: false);
    });
    startTimer();
    pageController = PageController();
  }
  reCreatePageController() {
    pageController = PageController();
  }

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

  openMessage() {
    if (isFirst) {
      isFirst = false;
      return;
    }
    isFirst = false;
    emit(state.copyWith(
      showMessagePopup: true,
      indexSelected: TypeNavBar.message,
    ));
  }

  startTimer() {
    timeCounter = timeShowPopupMessage;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeCounter > 0) {
        timeCounter--;
      } else {
        closeMessage();
        timeCounter = timeShowPopupMessage;
      }
    });
  }

  resetTimer() {
    timeCounter = timeShowPopupMessage;
  }

  changePageView({required PageViewType type, bool? fromIdol}) async {
    switch (type) {
      case PageViewType.home:
        privateMode = false;
        await userRepository.callHadGuest();
      case PageViewType.call:
        privateMode = false;
      case PageViewType.private:
        privateMode = true;
        await userRepository.dontDistribute();
    }
    var index = type.index;
    if ((index - state.currentPageView).abs() == 1) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutExpo);
    } else {
      pageController.jumpToPage(index);
    }
    emit(state.copyWith(
        currentPageView: index, callFromIdol: fromIdol ?? false));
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

  @override
  Future<void> close() {
    print('---@close navbar cubit');
    _timer.cancel();
    pageController.dispose();
    return super.close();
  }
}

enum PageViewType { home, call, private }
