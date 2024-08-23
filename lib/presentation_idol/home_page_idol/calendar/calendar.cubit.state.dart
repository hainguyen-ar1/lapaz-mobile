import 'package:equatable/equatable.dart';

class CalendarCubitState extends Equatable {
  final DateTime selectedDate;
  final List<DateTime> selectedWeek;
  final DateTime selectedMonth;
  final List<List<DateTime>> mapDateShow;
  const CalendarCubitState({
    required this.selectedDate,
    required this.selectedMonth,
    required this.mapDateShow,
    required this.selectedWeek,
  });

  @override
  List<Object> get props => [
        selectedDate,
        selectedMonth,
        mapDateShow,
        selectedWeek,
        selectedWeek.length
      ];

  CalendarCubitState copyWith({
    DateTime? selectedDate,
    List<DateTime>? selectedWeek,
    DateTime? selectedMonth,
    List<List<DateTime>>? mapDateShow,
  }) {
    return CalendarCubitState(
      selectedDate: selectedDate ?? this.selectedDate,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      mapDateShow: mapDateShow ?? this.mapDateShow,
      selectedWeek: selectedWeek ?? this.selectedWeek,
    );
  }
}

List<String> listWeek = [ "月", "火", "水", "木", "金", "土", "日"];
List<String> listHour = [
  "00:00",
  "01:00",
  "02:00",
  "03:00",
  "04:00",
  "05:00",
  "06:00",
  "07:00",
  "08:00",
  "09:00",
  "10:00",
  "11:00",
  "12:00",
  "13:00",
  "14:00",
  "15:00",
  "16:00",
  "17:00",
  "18:00",
  "19:00",
  "20:00",
  "21:00",
  "22:00",
  "23:00",
];

String formatDate(DateTime date) {
  int month = date.month;
  int year = date.year;
  String formattedDate = '$month月 $year';

  return formattedDate;
}

bool isSameWeek(DateTime date1, DateTime date2) {
  DateTime startOfWeekDate2 = date2.subtract(Duration(days: date2.weekday - 1));
  return startOfWeekDate2.year == date1.year &&
      startOfWeekDate2.month == date1.month &&
      startOfWeekDate2.day == date1.day;
}
