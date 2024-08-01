import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_idol/home_page_idol/calendar/select_calendar/select.calendar.dart';

import 'summary_calendar/summary.calendar.dart';
import 'table_calendar/table.calendar.cubit.dart';
import 'table_calendar/table.calendar.widget.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    var widthScreen = MediaQuery.of(context).size.width;
    return (widthScreen > 1840)
        ? Row(
            children: [
              Container(
                width: 303,
                height: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                    border:
                        Border(right: BorderSide(color: MyColor.neutral100))),
                child: const SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectCalendar(),
                      SummaryCalendarWidget(),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  height: double.infinity,
                  child: MultiBlocProvider(providers: [
                    BlocProvider(
                      lazy: false,
                      create: (context) => TableCalendarCubit(),
                    ),
                  ], child: const TableCalendarWidget()),
                ),
              )
            ],
          )
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Container(
                  width: 300,
                  height: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: const BoxDecoration(
                      border:
                          Border(right: BorderSide(color: MyColor.neutral100))),
                  child: const SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SelectCalendar(),
                        SummaryCalendarWidget(),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: double.infinity,
                  width: 1540,
                  child: MultiBlocProvider(providers: [
                    BlocProvider(
                      lazy: false,
                      create: (context) => TableCalendarCubit(),
                    ),
                  ], child: const TableCalendarWidget()),
                )
              ],
            ),
          );
  }
}
