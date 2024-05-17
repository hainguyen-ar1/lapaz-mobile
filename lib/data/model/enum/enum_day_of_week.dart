import 'package:lapaz/const/strings/string.content.dart';

enum DayOfWeek {
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  sunday
}

extension StringOfDate on DayOfWeek {
  String get textEngDefault {
    switch (this) {
      case DayOfWeek.monday:
        return 'Monday';
      case DayOfWeek.tuesday:
        return 'Tuesday';
      case DayOfWeek.wednesday:
        return 'Wednesday';
      case DayOfWeek.thursday:
        return 'Thursday';
      case DayOfWeek.friday:
        return 'Friday';
      case DayOfWeek.saturday:
        return 'Saturday';
      case DayOfWeek.sunday:
        return 'Sunday';
    }
  }

  String get toDayOfWeekJapan {
    switch (this) {
      case DayOfWeek.monday:
        return StringContent.monday.text;
      case DayOfWeek.tuesday:
        return StringContent.tuesday.text;
      case DayOfWeek.wednesday:
        return StringContent.wednesday.text;
      case DayOfWeek.thursday:
        return StringContent.thursday.text;
      case DayOfWeek.friday:
        return StringContent.friday.text;
      case DayOfWeek.saturday:
        return StringContent.saturday.text;
      case DayOfWeek.sunday:
        return StringContent.sunday.text;
    }
  }

  String get toDayOfWeekEngEco {
    switch (this) {
      case DayOfWeek.monday:
        return 'Mon';
      case DayOfWeek.tuesday:
        return 'Tue';
      case DayOfWeek.wednesday:
        return 'Web';
      case DayOfWeek.thursday:
        return 'Thu';
      case DayOfWeek.friday:
        return 'Fri';
      case DayOfWeek.saturday:
        return 'Sat';
      case DayOfWeek.sunday:
        return 'Sun';
    }
  }
}
