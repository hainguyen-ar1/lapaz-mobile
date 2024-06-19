import 'package:flutter/widgets.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'dart:math';

extension SizeExtension on double {
  double get toSizeWidth {
    var widthData = WidgetsBinding
            .instance.platformDispatcher.views.first.physicalSize.width /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    // print('widthData: $widthData');
    return widthData *
        this /
        ((buildType == TypeUserLogin.tablet || buildType == TypeUserLogin.admin)
            ? 1133
            : 1920);
  }

  double get toSizeHeight {
    var heightData = (WidgetsBinding
                .instance.platformDispatcher.views.first.physicalSize.height /
            WidgetsBinding
                .instance.platformDispatcher.views.first.devicePixelRatio) -
        24;
    // print('---heightData: $heightData');

    return heightData *
        this /
        ((buildType == TypeUserLogin.tablet || buildType == TypeUserLogin.admin)
            ? 744
            : 1080);
  }
}

extension SizeScale on num {
  double get width {
    var widthData = WidgetsBinding
            .instance.platformDispatcher.views.first.physicalSize.width /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    // print('widthData: $widthData');
    return widthData *
        toDouble() /
        ((buildType == TypeUserLogin.tablet || buildType == TypeUserLogin.admin)
            ? 1133
            : 1920);
  }

  double get height {
    var heightData = (WidgetsBinding
                .instance.platformDispatcher.views.first.physicalSize.height /
            WidgetsBinding
                .instance.platformDispatcher.views.first.devicePixelRatio) -
        24;
    // print('---heightData: $heightData');

    return heightData *
        toDouble() /
        ((buildType == TypeUserLogin.tablet || buildType == TypeUserLogin.admin)
            ? 744
            : 1080);
  }
}

String genUid({required int length}) {
  const characters =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  return String.fromCharCodes(Iterable.generate(
    length,
    (_) => characters.codeUnitAt(random.nextInt(characters.length)),
  ));
}

int genIntId({required int length}) {
  Random random = Random();
  int min = pow(10, length - 1)
      as int; // Giá trị tối thiểu, ví dụ 1000 cho length = 4
  int maxx =
      pow(10, length) as int; // Giá trị tối đa, ví dụ 9999 cho length = 4

  int max = maxx - 1;
  return min + random.nextInt(max - min + 1);
}
