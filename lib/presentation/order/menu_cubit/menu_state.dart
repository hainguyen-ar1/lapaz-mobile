part of 'menu_cubit.dart';

class MenuState extends Equatable {
  final DishEntities dishEntities;
  const MenuState({required this.dishEntities});

  @override
  List<Object> get props => [dishEntities];

  MenuState copyWith({DishEntities? dishEntities}) {
    return MenuState(dishEntities: dishEntities ?? this.dishEntities);
  }
}
