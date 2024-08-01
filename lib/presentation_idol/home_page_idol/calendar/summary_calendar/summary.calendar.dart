import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lapaz/const/strings/string.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type.calendar.idol.dart';

class SummaryCalendarWidget extends StatelessWidget {
  const SummaryCalendarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(MyString.summary,
            style: MyTextStyle.title1.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF27272A))),
        const SizedBox(height: 24),
        ...listSummaryCalendarModel.map((element) => Container(
              height: 32,
              margin: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          height: 32,
                          width: 32,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                              color: element.typeCalendarIdol.getColor,
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        Text(
                          element.typeCalendarIdol.getName,
                          style: MyTextStyle.body1.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF808089)),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "${element.count}件",
                    style: MyTextStyle.body1.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF27272A)),
                  )
                ],
              ),
            ))
      ],
    );
  }
}

List<SummaryCalendarModel> listSummaryCalendarModel = [
  SummaryCalendarModel(typeCalendarIdol: TypeCalendarIdol.booked, count: 6),
  SummaryCalendarModel(typeCalendarIdol: TypeCalendarIdol.completed, count: 3),
  SummaryCalendarModel(typeCalendarIdol: TypeCalendarIdol.started, count: 1),
  SummaryCalendarModel(
      typeCalendarIdol: TypeCalendarIdol.notYetCompleted, count: 2),
  SummaryCalendarModel(typeCalendarIdol: TypeCalendarIdol.cancelled, count: 4),
];

class SummaryCalendarModel {
  final TypeCalendarIdol typeCalendarIdol;
  final int count;
  SummaryCalendarModel({
    required this.typeCalendarIdol,
    required this.count,
  });
}
