part of 'menu_cubit.dart';

class MenuState extends Equatable {
  final DishEntities dishEntities;
  final List<ItemCateLv1> categoryLv1;
  final int changeCate1;
  final List<ItemCateLv2> categoryLv2;
  final int changeCate2;
  final List<ItemCateLv3> categoryLv3;
  final int changeCate3;
  final int idCate1selected;
  final int idCate2selected;
  final int currentIndexLv1;

  const MenuState(
      {required this.dishEntities,
      required this.categoryLv1,
      required this.changeCate1,
      required this.categoryLv2,
      required this.changeCate2,
      required this.categoryLv3,
      required this.changeCate3,
      required this.idCate1selected,
      required this.currentIndexLv1,
      required this.idCate2selected});

  @override
  List<Object> get props => [
        dishEntities,
        categoryLv1,
        categoryLv2,
        categoryLv3,
        changeCate1,
        changeCate2,
        changeCate3,
        idCate1selected,
        idCate2selected,
        currentIndexLv1
      ];

  MenuState copyWith({
    DishEntities? dishEntities,
    List<ItemCateLv1>? categoryLv1,
    int? changeCate1,
    List<ItemCateLv2>? categoryLv2,
    int? changeCate2,
    List<ItemCateLv3>? categoryLv3,
    int? changeCate3,
    int? idCate1selected,
    int? idCate2selected,
    int? currentIndexLv1,
  }) {
    return MenuState(
      dishEntities: dishEntities ?? this.dishEntities,
      categoryLv1: categoryLv1 ?? this.categoryLv1,
      changeCate1: changeCate1 ?? this.changeCate1,
      categoryLv2: categoryLv2 ?? this.categoryLv2,
      changeCate2: changeCate2 ?? this.changeCate2,
      categoryLv3: categoryLv3 ?? this.categoryLv3,
      changeCate3: changeCate3 ?? this.changeCate3,
      idCate1selected: idCate1selected ?? this.idCate1selected,
      idCate2selected: idCate2selected ?? this.idCate2selected,
      currentIndexLv1: currentIndexLv1 ?? this.currentIndexLv1,
    );
  }
}
