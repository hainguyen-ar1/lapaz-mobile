// kind: [:orderFood, :staff, :report]
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';

enum NotificationKind { orderFood, staff, report, none }

extension ValueOfKindNoti on NotificationKind {
  Widget get icon {
    switch (this) {
      case NotificationKind.orderFood:
        return SvgPicture.asset(AssetPath().icOrderFood);
      case NotificationKind.staff:
        return SvgPicture.asset(AssetPath().icBellStaff);
      case NotificationKind.report:
        return SvgPicture.asset(AssetPath().icReport);
      case NotificationKind.none:
        return SvgPicture.asset(AssetPath().icReport);
    }
  }
}
