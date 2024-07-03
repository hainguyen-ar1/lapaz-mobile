import 'package:flutter/material.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';

///:waiting, :surving, :finished, :dontDistrub, :available

enum StatusUserFirebase {
  available,
  waiting,
  surving,
  finished,
  dontDistrub,
  hadGuest,
  none
}

extension ValueUserFirebase on StatusUserFirebase {
  String get textButtonTable {
    switch (this) {
      case StatusUserFirebase.available:
        return '';
      case StatusUserFirebase.waiting:
        return StringContent.textButtonWaitingTable.text;
      case StatusUserFirebase.surving:
        return StringContent.textButtonWaitingTable.text;
      case StatusUserFirebase.finished:
        return '';
      case StatusUserFirebase.dontDistrub:
        return '';
      case StatusUserFirebase.none:
        return '';
      case StatusUserFirebase.hadGuest:
        return '';
    }
  }

  Color? get colorBgrTableItem {
    switch (this) {
      case StatusUserFirebase.available:
        return MyColor.neutral50;
      case StatusUserFirebase.waiting:
        return MyColor.secondary50;
      case StatusUserFirebase.surving:
        return MyColor.secondary50;
      case StatusUserFirebase.finished:
        return MyColor.neutral50;
      case StatusUserFirebase.dontDistrub:
        return MyColor.neutral50;
      case StatusUserFirebase.none:
        return MyColor.neutral50;
      case StatusUserFirebase.hadGuest:
        return MyColor.neutral50;
    }
  }

  Color get colorButtonTableItem {
    switch (this) {
      case StatusUserFirebase.available:
        return MyColor.neutral50;
      case StatusUserFirebase.waiting:
        return MyColor.primary500;
      case StatusUserFirebase.surving:
        return MyColor.neutral400;
      case StatusUserFirebase.finished:
        return MyColor.neutral50;
      case StatusUserFirebase.dontDistrub:
        return MyColor.neutral50;
      case StatusUserFirebase.none:
        return MyColor.neutral50;
      case StatusUserFirebase.hadGuest:
        return MyColor.neutral50;
    }
  }

  String get text2 {
    switch (this) {
      case StatusUserFirebase.available:
        return '';
      case StatusUserFirebase.waiting:
        return StringContent.textButtonWaitingTable.text;
      case StatusUserFirebase.surving:
        return StringContent.textButtonWaitingTable.text;
      case StatusUserFirebase.finished:
        return '';
      case StatusUserFirebase.dontDistrub:
        return '';
      case StatusUserFirebase.none:
        return '';
      case StatusUserFirebase.hadGuest:
        return '';
    }
  }
}
