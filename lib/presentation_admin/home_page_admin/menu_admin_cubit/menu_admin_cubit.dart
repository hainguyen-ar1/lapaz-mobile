import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

part 'menu_admin_state.dart';

class MenuAdminCubit extends Cubit<MenuAdminState> {
  MenuAdminCubit()
      : super(const MenuAdminState(typeSelected: IconLeftMenuAdminType.tablet));

  changeSelect({required IconLeftMenuAdminType type}) {
    emit(state.copyWith(typeSelected: type));
  }
}
