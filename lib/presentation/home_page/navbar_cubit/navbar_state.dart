part of 'navbar_cubit.dart';

class NavbarState extends Equatable {
  final TypeNavBar indexSelected;
  final bool showMessagePopup;
  final int currentPageView;
  final bool showNavBar;
  final bool showOrderStack;
  final bool callFromIdol;

  const NavbarState(
      {required this.indexSelected,
      required this.showMessagePopup,
      required this.showNavBar,
      required this.showOrderStack,
      required this.currentPageView,
      required this.callFromIdol});

  @override
  List<Object> get props => [
        indexSelected,
        showMessagePopup,
        currentPageView,
        showNavBar,
        showOrderStack,
        callFromIdol
      ];

  NavbarState copyWith({
    TypeNavBar? indexSelected,
    bool? showMessagePopup,
    int? currentPageView,
    bool? showNavBar,
    bool? showOrderStack,
    bool? callFromIdol,
  }) {
    return NavbarState(
      indexSelected: indexSelected ?? this.indexSelected,
      showMessagePopup: showMessagePopup ?? this.showMessagePopup,
      currentPageView: currentPageView ?? this.currentPageView,
      showNavBar: showNavBar ?? this.showNavBar,
      showOrderStack: showOrderStack ?? this.showOrderStack,
      callFromIdol: callFromIdol ?? this.callFromIdol,
    );
  }
}
