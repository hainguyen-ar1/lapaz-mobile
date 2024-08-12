import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

import '../calendar.cubit.dart';
import '../calendar.cubit.state.dart';
import 'component.table.calender.dart';
import 'table.calendar.cubit.dart';
import 'table.calendar.cubit.state.dart';

class TableCalendarWidget extends StatelessWidget {
  const TableCalendarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalendarCubit, CalendarCubitState>(
      builder: (context, calendarCubitState) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formatDate(calendarCubitState.selectedDate),
                style: MyTextStyle.title1.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.black),
              ),
              const SizedBox(height: 24),
              Expanded(
                  child:
                      BlocBuilder<TableCalendarCubit, TableCalendarCubitState>(
                          builder: (context, tableCalendarCubitState) =>
                              SizedBox(
                                child: ComponentTableCalendar(
                                  listData: tableCalendarCubitState.listData,
                                  // dayOfWeek: calendarCubitState.selectedWeek,
                                  dayOfWeek: [
                                    DateTime(2024, 08, 05),
                                    DateTime(2024, 08, 06),
                                    DateTime(2024, 08, 07),
                                    DateTime(2024, 08, 08),
                                    DateTime(2024, 08, 09),
                                    DateTime(2024, 08, 10),
                                    DateTime(2024, 08, 11),
                                  ],
                                ),
                              )))
            ],
          ),
        );
      },
    );
  }
}
