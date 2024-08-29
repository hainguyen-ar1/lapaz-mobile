part of 'listen.all.tablet.cubit.dart';

class ListenAllTabletCubitState extends Equatable {
  final ListenAllTabletStatus status;
  final List<DataTablet> listTablet;
  const ListenAllTabletCubitState(
      {required this.listTablet, required this.status});

  @override
  List<Object> get props => [listTablet, listTablet.length, status];

  ListenAllTabletCubitState copyWith({
    List<DataTablet>? listTablet,
    ListenAllTabletStatus? status,
  }) {
    return ListenAllTabletCubitState(
      listTablet: listTablet ?? this.listTablet,
      status: status ?? this.status,
    );
  }
}

enum ListenAllTabletStatus { initial, loading, success, error }
