// ignore_for_file: empty_catches

import 'package:intl/intl.dart';
import 'package:lapaz/const/strings/string_region.dart';
import 'package:lapaz/data/model/enum/enum_day_of_week.dart';

import '../strings/string.asset.dart';

extension StringToTime on String {
  String toFormatTimeByRegion({String? formatInput}) {
    try {
      var region = StringRegion.regiontype;
      switch (region) {
        case RegionType.jp:
          return toFormatTime(
              formatOutput: 'yyyy年MM月dd日', formatInput: formatInput);
        case RegionType.us:
          return toFormatTime(
              formatOutput: 'yyyy-MM-dd', formatInput: formatInput);
        case RegionType.vn:
          return toFormatTime(
              formatOutput: 'yyyy-MM-dd', formatInput: formatInput);
      }
    } catch (e) {
      print('StringToTime toFormatTime error');
      return '';
    }
  }

  String toFormatTime({required String formatOutput, String? formatInput}) {
    try {
      DateTime formattedDate =
          DateFormat(formatInput ?? 'yyyy-MM-ddTHH:mm:ssZ').parse(this);
      return DateFormat(formatOutput).format(formattedDate);
    } catch (e) {
      print('StringToTime toFormatTime error');
      return '';
    }
  }

  String toDayOfWeek({String? formatInput}) {
    try {
      DateTime formattedDate =
          DateFormat(formatInput ?? 'yyyy-MM-ddTHH:mm:ssZ').parse(this);
      var dayOfWeek = DateFormat('EEEE').format(formattedDate);
      var dayOutPut = DayOfWeek.values
          .firstWhere((element) => element.textEngDefault == dayOfWeek)
          .toDayOfWeekJapan;
      return dayOutPut;
    } catch (e) {
      print('StringToTime toFormatTime error');
      return '';
    }
  }

  String getDayOfWeek() {
    try {
      var dayOutPut = DayOfWeek.values
          .firstWhere((element) => element.textEngDefault == this)
          .toDayOfWeekEngEco;
      return dayOutPut;
    } catch (e) {
      return '';
    }
  }

  String revokeTimeZone() {
    if (contains('+') && split('+').length == 2) {
      return split('+')[0];
    } else {
      return this;
    }
  }

  String get toMessageTime {
    try {
      DateTime formattedDate = DateFormat('yyyy/MM/dd HH:mm:ss')
          .parse(this)
          .add(const Duration(hours: 7));
      return DateFormat('HH:mm').format(formattedDate);
    } catch (e) {
      print('StringToTime toMyDateTime error');
      return '';
    }
  }
}

extension TimeFromMilisecond on int {
  String get time {
    var hours = this ~/ (3600 * 1000);
    var minutes = (this % (3600 * 1000)) ~/ (60 * 1000);
    var seconds = ((this % (3600 * 1000)) % (60 * 1000)) ~/ 1000;
    var value = '';
    if (hours > 0) {
      value = '$value $hours h';
    }
    if (minutes > 0) {
      value = '$value $minutes \'';
    }
    if (seconds > 0) {
      value = '$value $seconds giây';
    }
    return value;
  }

  String get displayTime {
    var duration = Duration(seconds: this);
    if (duration.inHours > 0) {
      return '${duration.inHours.toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (duration.inMinutes % 60 > 0) {
      return '${(duration.inMinutes % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (duration.inSeconds % 3600 > 0) {
      return '00:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    }
    return '00:00';
  }
}

extension StringToAge on String {
  int get toAge {
    try {
      DateTime formattedDate = DateFormat('yyyy/MM/dd').parse(this);
      return DateTime.now().year - formattedDate.year;
    } catch (e) {
      print('StringToAge toAge error');
      return 0;
    }
  }
}

extension DurationDisplay on Duration {
  String get display {
    if (inHours > 0) {
      return '${inHours.toString().padLeft(2, '0')}:${(inSeconds % 60).toString().padLeft(2, '0')}:${(inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (inMinutes % 60 > 0) {
      return '${(inMinutes % 60).toString().padLeft(2, '0')}:${(inSeconds % 60).toString().padLeft(2, '0')}';
    }
    if (inSeconds % 3600 > 0) {
      return '00:${(inSeconds % 60).toString().padLeft(2, '0')}';
    }
    return '00:00';
  }
}

extension DisplayTimeExtension on String {
  String get disPlayTimeOnlineFromNow {
    var time = toMyTime;
    if (time == null) return '';
    var distanceTime = DateTime.now().difference(toMyTime!);
    if (distanceTime.inSeconds < 60) {
      return '${distanceTime.inSeconds}${MyString.timeSecond}';
    }
    if (distanceTime.inMinutes < 60) {
      return '${distanceTime.inMinutes}${MyString.timeMinute}';
    }
    return '${distanceTime.inHours}${MyString.timeHour}';
  }

  String get disPlayTimeFromNow {
    if (isEmpty) return MyString.timeNone;
    var time = toMyTime;
    if (time == null) return MyString.timeNone;
    var distanceTime = DateTime.now().difference(toMyTime!);
    if (distanceTime.inSeconds < 60) {
      return '${distanceTime.inSeconds}${MyString.timeSecond}';
    }
    if (distanceTime.inMinutes < 60) {
      return '${distanceTime.inMinutes}${MyString.timeMinute}';
    }
    return '${distanceTime.inHours}${MyString.timeHour}';
  }

  DateTime? get toMyDateTime {
    try {
      var format = DateFormat('yyyy/MM/dd');
      return format.parse(this).add(const Duration(hours: 7));
    } catch (e) {
      return null;
    }
  }

  DateTime? get toMyTime {
    try {
      var format = DateFormat('yyyy/MM/dd HH:mm:ss');
      return format.parse(this).add(const Duration(hours: 7));
    } catch (e) {
      return null;
    }
  }
}

String formatDateTimeConversation(String date) {
  try {
    DateTime dateTime = DateTime.parse(date).toLocal();
    DateTime currentDate = DateTime.now();
    if (dateTime.year == currentDate.year &&
        dateTime.month == currentDate.month &&
        dateTime.day == currentDate.day) {
      String formattedTime =
          "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
      return formattedTime;
    } else {
      String formattedDate =
          "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}";
      return formattedDate;
    }
  } catch (e) {}
  return "";
}

String getHourandMinuteTime(String? dateTime) {
  if (dateTime != null) {
    try {
      return DateFormat("HH:mm").format(DateTime.parse(dateTime).toLocal());
    } catch (e) {
      print("Error: $e");
      return "";
    }
  }
  return "";
}

String getDayMonthYear(String? dateTime) {
  if (dateTime != null) {
    try {
      return DateFormat("dd/MM/yyyy")
          .format(DateTime.parse(dateTime).toLocal());
    } catch (e) {
      print("Error: $e");
      return "";
    }
  }
  return "";
}

extension TimeDuration on int {
  String toDuration() {
    final duration = Duration(seconds: this);
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }
}

extension StringNullAbleToTime on String? {
  String toHHmm() {
    try {
      if (this == null) return '';
      DateTime dateTime = DateTime.parse(this!);
      String formattedTime = DateFormat('HH:mm').format(dateTime);
      return formattedTime;
    } catch (e) {
      return '';
    }
  }
}

Duration parseDuration(String time) {
  List<String> parts = time.split(':');
  int minutes = int.parse(parts[0]);
  List<String> secParts = parts[1].split('.');
  int seconds = int.parse(secParts[0]);

  return Duration(minutes: minutes, seconds: seconds);
}

// Hàm định dạng Duration thành chuỗi thời gian
String formatDuration(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  String minutes = twoDigits(duration.inMinutes.remainder(60));
  String seconds = twoDigits(duration.inSeconds.remainder(60));

  return "$minutes:$seconds";
}
