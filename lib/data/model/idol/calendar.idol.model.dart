import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';
import '../enum/type.calendar.idol.dart';

part 'calendar.idol.model.g.dart';

@JsonSerializable()
class CalendarIdolModel {
  final int? id;
  final String? restaurantId;
  final String? restaurantName;
  final String? startDate;
  final String? endDate;
  final TypeCalendarIdol? status;
  factory CalendarIdolModel.fromJson(Map<String, dynamic> json) =>
      _$CalendarIdolModelFromJson(json);

  CalendarIdolModel(
      {this.id,
      this.restaurantId,
      this.restaurantName,
      this.startDate,
      this.endDate,
      this.status});

  Map<String, dynamic> toJson() => _$CalendarIdolModelToJson(this);

  CalendarIdolModel copyWith({
    int? id,
    String? restaurantId,
    String? restaurantName,
    String? startDate,
    String? endDate,
    TypeCalendarIdol? status,
  }) {
    return CalendarIdolModel(
      id: id ?? this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
    );
  }

  String get showTime {
    try {
      String timeStar = '';
      String timeEnd = '';
      if (startDate != null) {
        DateTime start = DateTime.parse(startDate!).toLocal();
        timeStar = DateFormat("HH:mm").format(start);
        timeStar = "$timeStar - ";
      }
      if (endDate != null) {
        DateTime end = DateTime.parse(endDate!).toLocal();
        timeEnd = DateFormat("HH:mm").format(end);
      }
      return "$timeStar$timeEnd";
    } catch (e) {
      return "";
    }
  }

  int get timeBooking {
    try {
      if (startDate == null || endDate == null) {
        return 0;
      }
      DateTime start = DateTime.parse(startDate ?? "").toLocal();
      DateTime end = DateTime.parse(endDate ?? "").toLocal();

      int differenceInMinutes = end.difference(start).inMinutes;
      if (differenceInMinutes > 60) {
        return 0;
      }
      return differenceInMinutes;
    } catch (e) {
      return 0;
    }
  }

  int get daybooking {
    try {
      if (startDate == null) {
        return 0;
      }
      DateTime start = DateTime.parse(startDate ?? "").toLocal();
      return start.day;
    } catch (e) {
      return 0;
    }
  }

  int get hourbooking {
    try {
      if (startDate == null) {
        return 0;
      }
      DateTime start = DateTime.parse(startDate ?? "").toLocal();
      return start.hour;
    } catch (e) {
      return 0;
    }
  }

  int get minutebooking {
    try {
      if (startDate == null) {
        return 0;
      }
      DateTime start = DateTime.parse(startDate ?? "").toLocal();
      return start.minute;
    } catch (e) {
      return 0;
    }
  }
}
