import 'package:equatable/equatable.dart';

class ItemLeftBarCubitState extends Equatable {
  final String name;
  final String lastMessage;
  final int countUnread;
  const ItemLeftBarCubitState({
    required this.name,
    required this.lastMessage,
    required this.countUnread,
  });

  ItemLeftBarCubitState copyWith({
    String? name,
    String? lastMessage,
    int? countUnread,
  }) {
    return ItemLeftBarCubitState(
      name: name ?? this.name,
      lastMessage: lastMessage ?? this.lastMessage,
      countUnread: countUnread ?? this.countUnread,
    );
  }

  @override
  List<Object?> get props => [name, lastMessage, countUnread];
}
