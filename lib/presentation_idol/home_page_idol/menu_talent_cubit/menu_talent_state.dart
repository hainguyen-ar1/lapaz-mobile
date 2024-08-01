part of 'menu_talent_cubit.dart';

class MenuTalentState extends Equatable {
  final IconLeftMenuIdolType typeSelected;
  const MenuTalentState({
    required this.typeSelected,
  });

  @override
  List<Object> get props => [typeSelected];

  MenuTalentState copyWith(
      {IconLeftMenuIdolType? typeSelected}) {
    return MenuTalentState(
      typeSelected: typeSelected ?? this.typeSelected,
    );
  }
}
