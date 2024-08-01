import 'package:flutter_bloc/flutter_bloc.dart';

import 'calendar.cubit.state.dart';

class CalendarCubit extends Cubit<CalendarCubitState> {
  CalendarCubit()
      : super(CalendarCubitState(
            mapDateShow: const [],
            selectedDate: DateTime.now(),
            selectedMonth: DateTime.now(),
            selectedWeek: const [])) {
    initData();
  }

  initData() {
    emit(state.copyWith(mapDateShow: getCalendar(DateTime.now())));
    int index = -1;
    DateTime current = DateTime.now().toLocal();
    for (int i = 0; i < state.mapDateShow.length; i++) {
      for (var element in state.mapDateShow[i]) {
        if (element.month == current.month && element.day == current.day) {
          index = i;
          break;
        }
      }
    }
    if (index != -1) {
      emit(state.copyWith(selectedWeek: state.mapDateShow[index]));
    }
  }

  List<List<DateTime>> getCalendar(DateTime selectedDate) {
    List<List<DateTime>> mapDateShow = [];
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    DateTime lastDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 0);
    DateTime startDay =
        firstDayOfMonth.subtract(Duration(days: firstDayOfMonth.weekday - 1));
    for (DateTime date = startDay;
        date.isBefore(lastDayOfMonth) || date.weekday != 1;
        date = date.add(const Duration(days: 1))) {
      if (date.weekday == 1) {
        mapDateShow.add([]);
      }
      mapDateShow.last.add(date);
    }

    return mapDateShow;
  }

  void changeMonth(DateTime month) {
    emit(
      state.copyWith(
        selectedMonth: month,
        mapDateShow: getCalendar(month),
      ),
    );
  }

  void selectDate(DateTime date, int index) {
    var mapnew = getCalendar(date);
    emit(
      state.copyWith(
          selectedDate: date,
          selectedMonth: date,
          mapDateShow: mapnew,
          selectedWeek: mapnew[index]),
    );
  }
}
