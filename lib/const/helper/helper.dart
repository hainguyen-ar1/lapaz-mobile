import 'package:flutter/widgets.dart';

extension SizeExtension on double {
  double get toSizeWidth {
    var widthData = WidgetsBinding
            .instance.platformDispatcher.views.first.physicalSize.width /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    print('widthData: $widthData');
    return widthData * this / 1133;
  }

  double get toSizeHeight {
    var heightData = WidgetsBinding
            .instance.platformDispatcher.views.first.physicalSize.height /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
   print('heightData: $heightData');

    return heightData * this / 744;
  }
}
