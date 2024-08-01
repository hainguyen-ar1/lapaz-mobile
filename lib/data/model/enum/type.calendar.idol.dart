import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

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
        return "予約済";
      case TypeCalendarIdol.completed:
        return "対応済";
      case TypeCalendarIdol.started:
        return "開始";
      case TypeCalendarIdol.notYetCompleted:
        return "未対応";
      case TypeCalendarIdol.cancelled:
        return "キャンセル済";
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
