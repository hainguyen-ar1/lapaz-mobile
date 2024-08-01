import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/enum/type.calendar.idol.dart';
import 'package:lapaz/data/model/idol/calendar.idol.model.dart';

class TableCalendarCubitState extends Equatable {
  final List<CalendarIdolModel> listData;
  final StatusTableCalender status;
  const TableCalendarCubitState({
    required this.listData,
    required this.status,
  });

  @override
  List<Object> get props => [status, listData, listData.length];

  TableCalendarCubitState copyWith(
      {List<CalendarIdolModel>? listData, StatusTableCalender? status}) {
    return TableCalendarCubitState(
      listData: listData ?? this.listData,
      status: status ?? this.status,
    );
  }
}

enum StatusTableCalender { initial, loading, success, error }

List<CalendarIdolModel> listDataFake = [
  CalendarIdolModel(
      id: 1,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-07-29 11:00:00',
      endDate: '2024-07-29 12:00:00',
      status: TypeCalendarIdol.cancelled),
  CalendarIdolModel(
      id: 2,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-07-30 11:00:00',
      endDate: '2024-07-30 12:00:00',
      status: TypeCalendarIdol.completed),
  CalendarIdolModel(
      id: 3,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-07-30 14:00:00',
      endDate: '2024-07-30 15:00:00',
      status: TypeCalendarIdol.completed),
  CalendarIdolModel(
      id: 4,
      restaurantId: "1",
      restaurantName: "レストラン2",
      startDate: '2024-07-30 15:00:00',
      endDate: '2024-07-30 16:00:00',
      status: TypeCalendarIdol.completed),
  CalendarIdolModel(
      id: 5,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-07-31 14:00:00',
      endDate: '2024-07-31 15:00:00',
      status: TypeCalendarIdol.started),
  CalendarIdolModel(
      id: 6,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-07-31 14:00:00',
      endDate: '2024-07-31 14:00:00',
      status: TypeCalendarIdol.notYetCompleted),
  CalendarIdolModel(
      id: 7,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-07-31 15:00:00',
      endDate: '2024-07-31 16:00:00',
      status: TypeCalendarIdol.notYetCompleted),
  CalendarIdolModel(
      id: 8,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-08-01 12:00:00',
      endDate: '2024-08-01 12:15:00',
      status: TypeCalendarIdol.booked),
  CalendarIdolModel(
      id: 9,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-08-01 12:15:00',
      endDate: '2024-08-01 12:45:00',
      status: TypeCalendarIdol.booked),
  CalendarIdolModel(
      id: 10,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-08-01 13:00:00',
      endDate: '2024-08-01 13:30:00',
      status: TypeCalendarIdol.booked),
  CalendarIdolModel(
      id: 11,
      restaurantId: "1",
      restaurantName: "レストラン1",
      startDate: '2024-08-01 14:00:00',
      endDate: '2024-08-01 14:30:00',
      status: TypeCalendarIdol.booked),
];
