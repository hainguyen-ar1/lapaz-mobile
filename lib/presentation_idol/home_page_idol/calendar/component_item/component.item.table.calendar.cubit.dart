// ignore_for_file: prefer_const_constructors

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/idol/calendar.idol.model.dart';

import 'component.item.table.calendar.cubit.state.dart';

class ComponentItemCalendarCubit
    extends Cubit<ComponentItemCalendarCubitState> {
  final String hour;
  final int day;
  final List<CalendarIdolModel> listDataAll;
  ComponentItemCalendarCubit(
      {required this.hour, required this.listDataAll, required this.day})
      : super(ComponentItemCalendarCubitState(
            listData: [], status: StatusItem.initial)) {
    setupData();
  }
  setupData() async {
    emit(state.copyWith(status: StatusItem.loading));
    List<String> parts = hour.split(':');
    int hourInt = int.parse(parts[0]);
    List<CalendarIdolModel> listDataSearch = [];
    await Future.delayed(Duration(milliseconds: 100));
    for (int i = 0; i < listDataAll.length; i++) {
      if (listDataAll[i].daybooking == day &&
          listDataAll[i].hourbooking == hourInt) {
        listDataSearch.add(listDataAll[i]);
      }
    }
    emit(state.copyWith(status: StatusItem.success, listData: listDataSearch));
  }
}
