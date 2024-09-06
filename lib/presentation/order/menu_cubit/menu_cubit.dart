import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/order/category_lv1.res.dart';
import 'package:lapaz/data/model/order/category_lv2.res.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/data/model/order/dish.res.dart';
import 'package:lapaz/data/repositories/order_repo.dart';
import 'package:lapaz/presentation/order/use_case/order.usecase.dart';

part 'menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  final OrderReposisotry _orderReposisotry = OrderReposisotry();
  MenuCubit()
      : super(
          MenuState(
              dishEntities: DishEntities(),
              categoryLv1: const [],
              changeCate1: 1,
              categoryLv2: const [],
              changeCate2: 2,
              categoryLv3: const [],
              changeCate3: 3,
              idCate1selected: 0,
              idCate2selected: 0,
              currentIndexLv1: 0),
        ) {
    getDishEntities();
    init3LevelCategory();
  }

  init3LevelCategory() async {
    var res = await _orderReposisotry.getCateLv1();
    res.when(
        success: (success) async {
          emit(state.copyWith(
              categoryLv1: success.data, changeCate1: state.changeCate1 + 1));
          if (success.data != null && success.data!.isNotEmpty) {
            var res2 = await _orderReposisotry.getCateLv2(
                genresId: success.data!.first.id ?? 0);
            emit(state.copyWith(idCate1selected: success.data!.first.id ?? 0));
            res2.when(
                success: (success2) async {
                  emit(state.copyWith(
                      categoryLv2: success2.data,
                      changeCate2: state.changeCate2 + 1));
                  if (success2.data != null && success2.data!.isNotEmpty) {
                    var res3 = await _orderReposisotry.getCateLv3(
                        genresId: success.data!.first.id ?? 0,
                        categoriesId: success2.data!.first.id ?? 0);
                    emit(state.copyWith(
                        idCate2selected: success2.data!.first.id ?? 0));
                    res3.when(
                        success: (success3) {
                          emit(state.copyWith(
                              categoryLv3: success3.data,
                              changeCate3: state.changeCate3 + 1));
                        },
                        error: (error3) {});
                  }
                },
                error: (error2) {});
          }
        },
        error: (error) {});
    print(
        '---data cate: ${state.categoryLv1.length} ${state.categoryLv2.length} ${state.categoryLv3.length}');
  }

  getDishEntities() async {
    var resFake = await OrderUsecase().getDishe();
    print('--menu  ${resFake.categoryLv1?.length}');
    emit(state.copyWith(dishEntities: resFake));
  }

  selectItemCategory1(
      {required int idItemCategory1, required Function onDone}) async {
    emit(state.copyWith(idCate1selected: idItemCategory1));
    var res2 = await _orderReposisotry.getCateLv2(genresId: idItemCategory1);
    res2.when(
      success: (success) async {
        if (success.data == null || success.data!.isEmpty) {
          onDone();
          emit(state.copyWith(
              categoryLv2: [],
              categoryLv3: [],
              changeCate2: state.changeCate2 + 1,
              changeCate3: state.changeCate3 + 1));
          return;
        }
        emit(state.copyWith(
            categoryLv2: success.data,
            changeCate2: state.changeCate2 + 1,
            idCate2selected: success.data!.first.id ?? 0));
        if (success.data != null && success.data!.isNotEmpty) {
          var res3 = await _orderReposisotry.getCateLv3(
              genresId: idItemCategory1,
              categoriesId: success.data!.first.id ?? 0);
          res3.when(
            success: (success3) {
              if (success3.data == null || success3.data!.isEmpty) {
                onDone();
                emit(state.copyWith(
                    categoryLv3: [], changeCate3: state.changeCate3 + 1));
                return;
              }
              onDone();
              emit(state.copyWith(
                  categoryLv3: success3.data,
                  changeCate3: state.changeCate3 + 1));
            },
            error: (error3) {
              onDone();
            },
          );
        }
      },
      error: (error) {
        onDone();
      },
    );
  }

  selectItemCategory2(
      {required int idItemCategory2, required Function onDone}) async {
    emit(state.copyWith(idCate2selected: idItemCategory2));
    var res3 = await _orderReposisotry.getCateLv3(
        genresId: state.idCate1selected, categoriesId: idItemCategory2);
    res3.when(
      success: (success3) {
        if (success3.data == null || success3.data!.isEmpty) {
          onDone();
          emit(state
              .copyWith(categoryLv3: [], changeCate3: state.changeCate3 + 1));
          return;
        }
        onDone();
        emit(state.copyWith(
            categoryLv3: success3.data, changeCate3: state.changeCate3 + 1));
      },
      error: (error3) {
        onDone();
      },
    );
  }
}
