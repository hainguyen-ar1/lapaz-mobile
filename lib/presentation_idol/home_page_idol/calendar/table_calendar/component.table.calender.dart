import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/idol/calendar.idol.model.dart';
import 'package:lapaz/presentation_idol/home_page_idol/calendar/calendar.cubit.state.dart';

import '../component_item/component.item.table.calendar.cubit.dart';
import '../component_item/component.item.table.calendar.dart';
import 'table.calendar.cubit.dart';

class ComponentTableCalendar extends StatelessWidget {
  final List<CalendarIdolModel> listData;
  final List<DateTime> dayOfWeek;
  const ComponentTableCalendar(
      {super.key, required this.listData, required this.dayOfWeek});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 80,
                decoration: const BoxDecoration(
                    color: Color(0xFFf8f8fc),
                    border: Border(
                      left: BorderSide(color: MyColor.colorBorderTables),
                      top: BorderSide(color: MyColor.colorBorderTables),
                      bottom: BorderSide(color: MyColor.colorBorderTables),
                    )),
                child: Row(
                  children: [
                    Container(
                      width: 93,
                      decoration: const BoxDecoration(
                          border: Border(
                        right: BorderSide(color: MyColor.colorBorderTables),
                      )),
                      child: Center(
                        child: Text("GMT+09",
                            style: MyTextStyle.title1.copyWith(
                                color: MyColor.colorTextTitleTable,
                                fontSize: 16)),
                      ),
                    ),
                    for (var i = 0; i < listWeek.length; i++)
                      Expanded(
                        child: Container(
                          decoration: const BoxDecoration(
                              border: Border(
                            right: BorderSide(color: MyColor.colorBorderTables),
                          )),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(listWeek[i],
                                  style: MyTextStyle.title1.copyWith(
                                      color: MyColor.colorTextTitleTable,
                                      fontSize: 16)),
                              Text(dayOfWeek[i].day.toString(),
                                  style: MyTextStyle.title1.copyWith(
                                      color: MyColor.neutral900,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16)),
                            ],
                          ),
                        ),
                      )
                  ],
                ),
              ),
            )
          ],
        ),
        Expanded(
            child: SingleChildScrollView(
              controller: context.read<TableCalendarCubit>().scrollController,
          child: Column(
            children: [
              for (var i = 0; i < listHour.length; i++)
                Row(
                  children: [
                    Expanded(
                        child: Container(
                      height: 163,
                      decoration: const BoxDecoration(
                          border: Border(
                        left: BorderSide(color: MyColor.colorBorderTables),
                        bottom: BorderSide(color: MyColor.colorBorderTables),
                      )),
                      child: Row(
                        children: [
                          Container(
                            width: 93,
                            decoration: const BoxDecoration(
                                border: Border(
                              right:
                                  BorderSide(color: MyColor.colorBorderTables),
                            )),
                            child: Center(
                              child: Text(listHour[i],
                                  style: MyTextStyle.title1.copyWith(
                                      color: MyColor.colorTextTitleTable,
                                      fontSize: 16)),
                            ),
                          ),
                          for (var j = 0; j < listWeek.length; j++)
                            Expanded(
                              child: Container(
                                decoration: const BoxDecoration(
                                    border: Border(
                                  right: BorderSide(
                                      color: MyColor.colorBorderTables),
                                )),
                                child: BlocProvider(
                                  create: (context) =>
                                      ComponentItemCalendarCubit(
                                    day: dayOfWeek[j].day,
                                    hour: listHour[i],
                                    listDataAll: listData,
                                  ),
                                  child: const ComponentItemCalendar(),
                                ),
                              ),
                            )
                        ],
                      ),
                    ))
                  ],
                )
            ],
          ),
        ))
      ],
    );
  }
}
