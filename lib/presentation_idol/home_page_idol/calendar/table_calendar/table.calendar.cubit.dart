import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'table.calendar.cubit.state.dart';

class TableCalendarCubit extends Cubit<TableCalendarCubitState> {
  final ScrollController scrollController = ScrollController();
  TableCalendarCubit()
      : super(TableCalendarCubitState(
            listData: listDataFake, status: StatusTableCalender.initial)) {
    initData();
  }

  void initData() async {
    Future.delayed(const Duration(milliseconds: 200)).then(
        (value) => scrollController.jumpTo((DateTime.now().hour * 163 - 163>0)?DateTime.now().hour * 163 - 163:0));
  }
}
