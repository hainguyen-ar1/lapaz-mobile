import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/order/dish.res.dart';
import 'package:lapaz/presentation/order/use_case/order.usecase.dart';

part 'menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  MenuCubit() : super(MenuState(dishEntities: DishEntities())) {
    getDishEntities();
  }

  getDishEntities() async {
    var resFake = await OrderUsecase().getDishe();
    print('--menu  ${resFake.categoryLv1?.length}');
    emit(state.copyWith(dishEntities: resFake));
  }
}
