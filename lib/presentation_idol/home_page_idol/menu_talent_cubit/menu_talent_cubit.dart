import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../icon_menu_idol.dart';

part 'menu_talent_state.dart';

class MenuTalentCubit extends Cubit<MenuTalentState> {
  MenuTalentCubit()
      : super(const MenuTalentState(typeSelected: IconLeftMenuIdolType.calendar));

  changeSelect({required IconLeftMenuIdolType type}) {
    emit(state.copyWith(typeSelected: type));
  }
}
