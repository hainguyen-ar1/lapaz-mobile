import 'package:equatable/equatable.dart';

import '../../../../data/model/idol/calendar.idol.model.dart';

class ComponentItemCalendarCubitState extends Equatable {
  final StatusItem status;
  final List<CalendarIdolModel> listData;
  const ComponentItemCalendarCubitState({
    required this.listData,
    required this.status,
  });

  @override
  List<Object> get props => [status, listData, listData.length];

  ComponentItemCalendarCubitState copyWith(
      {List<CalendarIdolModel>? listData, StatusItem? status}) {
    return ComponentItemCalendarCubitState(
      listData: listData ?? this.listData,
      status: status ?? this.status,
    );
  }
}

enum StatusItem { initial, loading, success, error }
