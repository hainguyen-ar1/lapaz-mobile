part of 'menu_admin_cubit.dart';

class MenuAdminState extends Equatable {
  final IconLeftMenuAdminType typeSelected;
  const MenuAdminState({
    required this.typeSelected,
  });

  @override
  List<Object> get props => [typeSelected];

  MenuAdminState copyWith(
      {IconLeftMenuAdminType? typeSelected,
      TabletAdminScreenShow? screenShow}) {
    return MenuAdminState(
      typeSelected: typeSelected ?? this.typeSelected,
    );
  }
}
