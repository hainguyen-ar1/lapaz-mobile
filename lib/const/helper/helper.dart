import 'package:flutter/widgets.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';

extension SizeExtension on double {
  double get toSizeWidth {
    var widthData = WidgetsBinding
            .instance.platformDispatcher.views.first.physicalSize.width /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    // print('widthData: $widthData');
    return widthData * this / (buildType == TypeUserLogin.tablet ? 1133 : 1920);
  }

  double get toSizeHeight {
    var heightData = (WidgetsBinding
                .instance.platformDispatcher.views.first.physicalSize.height /
            WidgetsBinding
                .instance.platformDispatcher.views.first.devicePixelRatio) -
        24;
    // print('---heightData: $heightData');

    return heightData * this / (buildType == TypeUserLogin.tablet ? 744 : 1080);
  }
}
