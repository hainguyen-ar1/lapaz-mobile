import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

import '../calendar.cubit.dart';
import '../calendar.cubit.state.dart';

class SelectCalendar extends StatelessWidget {
  const SelectCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalendarCubit, CalendarCubitState>(
      builder: (context, state) => Container(
        width: 260,
        height: state.mapDateShow.length < 6 ? 284 : 316,
        padding: const EdgeInsets.only(bottom: 24),
        margin: const EdgeInsets.only(bottom: 24),
        decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: MyColor.neutral100))),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    formatDate(state.selectedMonth),
                    style: MyTextStyle.title1.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ),
                Row(
                  children: [
                    InkWell(
                        onTap: () {
                          context.read<CalendarCubit>().changeMonth(DateTime(
                              state.selectedMonth.year,
                              state.selectedMonth.month - 1));
                        },
                        child: const Icon(Icons.arrow_back_ios, size: 14)),
                    InkWell(
                        onTap: () {
                          context.read<CalendarCubit>().changeMonth(DateTime(
                              state.selectedMonth.year,
                              state.selectedMonth.month + 1));
                        },
                        child: const Icon(Icons.arrow_forward_ios, size: 14)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 24),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: listWeek
                    .map((weekItem) => Expanded(
                            child: Center(
                                child: Text(
                          weekItem,
                          style: MyTextStyle.body1.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF808089)),
                        ))))
                    .toList()),
            const SizedBox(height: 4),
            Column(children: [
              for (var i = 0; i < state.mapDateShow.length; i++)
                Container(
                  decoration: BoxDecoration(
                      color: isSameWeek(
                              state.mapDateShow[i].first, state.selectedDate)
                          ? const Color(0xFFfdf6e7)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: state.mapDateShow[i].map((date) {
                      return Expanded(
                        child: InkWell(
                          onTap: () {
                            context.read<CalendarCubit>().selectDate(date, i);
                          },
                          child: Container(
                            width: 32,
                            height: 32,
                            margin: const EdgeInsets.all(2.5),
                            padding: const EdgeInsets.all(2.5),
                            decoration: BoxDecoration(
                                color: (date.day == state.selectedDate.day &&
                                        date.month == state.selectedDate.month)
                                    ? const Color(0xFFEBA400)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8)),
                            child: Center(
                              child: Text(
                                DateFormat('d').format(date), // Hiển thị ngày
                                textAlign: TextAlign.center,
                                style: MyTextStyle.body1.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: date.month == state.selectedMonth.month
                                      ? Colors.black
                                      : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                )
            ]),
          ],
        ),
      ),
    );
  }
}
