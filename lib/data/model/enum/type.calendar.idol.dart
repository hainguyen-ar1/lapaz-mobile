import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/const/strings/string.asset.dart';

enum TypeCalendarIdol {
  @JsonValue("booked")
  booked,

  @JsonValue("completed")
  completed,

  @JsonValue("started")
  started,

  @JsonValue("notYetCompleted")
  notYetCompleted,

  @JsonValue("cancelled")
  cancelled,
}

extension ValueOnTypeCalendarIdol on TypeCalendarIdol {
  String get getName {
    switch (this) {
      case TypeCalendarIdol.booked:
        return MyString.titleBooked;
      case TypeCalendarIdol.completed:
        return MyString.titleCompleted;
      case TypeCalendarIdol.started:
        return MyString.titleStarted;
      case TypeCalendarIdol.notYetCompleted:
        return MyString.titleNotYetCompleted;
      case TypeCalendarIdol.cancelled:
        return MyString.titleCancelled;
    }
  }

  Color get getColor {
    switch (this) {
      case TypeCalendarIdol.booked:
        return const Color(0xFF1B4BA9);
      case TypeCalendarIdol.completed:
        return const Color(0xFF808089);
      case TypeCalendarIdol.started:
        return const Color(0xFFEBA400);
      case TypeCalendarIdol.notYetCompleted:
        return const Color(0xFF03A63C);
      case TypeCalendarIdol.cancelled:
        return const Color(0xFFC31B17);
    }
  }

    Color get getColorBackground {
    switch (this) {
      case TypeCalendarIdol.booked:
        return const Color(0xFFECF1FA);
      case TypeCalendarIdol.completed:
        return const Color(0xFFF8F8FC);
      case TypeCalendarIdol.started:
        return const Color(0xFFFDF6E6);
      case TypeCalendarIdol.notYetCompleted:
        return const Color(0xFFE6F6EC);
      case TypeCalendarIdol.cancelled:
        return const Color(0xFFF9E8E8);
    }
  }
}
