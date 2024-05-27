part of 'navbar_cubit.dart';

class NavbarState extends Equatable {
  final TypeNavBar indexSelected;
  final bool showMessagePopup;
  final int currentPageView;
  final bool showNavBar;

  const NavbarState(
      {required this.indexSelected,
      required this.showMessagePopup,
      required this.showNavBar,
      required this.currentPageView});

  @override
  List<Object> get props =>
      [indexSelected, showMessagePopup, currentPageView, showNavBar];

  NavbarState copyWith({
    TypeNavBar? indexSelected,
    bool? showMessagePopup,
    int? currentPageView,
    bool? showNavBar,
  }) {
    return NavbarState(
      indexSelected: indexSelected ?? this.indexSelected,
      showMessagePopup: showMessagePopup ?? this.showMessagePopup,
      currentPageView: currentPageView ?? this.currentPageView,
      showNavBar: showNavBar ?? this.showNavBar,
    );
  }
}
