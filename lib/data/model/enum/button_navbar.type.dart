import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';

enum TypeNavBar { staffCall, message, order, none }

extension ValueOfEnumTypeNavBar on TypeNavBar {
  String get textJP {
    switch (this) {
      case TypeNavBar.staffCall:
        return StringContent.navStaffCall.jp;
      case TypeNavBar.message:
        return StringContent.navMessage.jp;
      case TypeNavBar.order:
        return StringContent.navOrder.jp;
      case TypeNavBar.none:
        return "";
    }
  }

  String get textENG {
    switch (this) {
      case TypeNavBar.staffCall:
        return StringContent.navStaffCall.us ?? 'STAFF CALL';
      case TypeNavBar.message:
        return StringContent.navMessage.us ?? 'MESSAGE';
      case TypeNavBar.order:
        return StringContent.navOrder.us ?? 'ORDER';
      case TypeNavBar.none:
        return "";
    }
  }

  String get iconPath {
    switch (this) {
      case TypeNavBar.staffCall:
        return AssetPath().icBell;
      case TypeNavBar.message:
        return AssetPath().icMess;
      case TypeNavBar.order:
        return AssetPath().icOrder;
      case TypeNavBar.none:
        return "";
    }
  }
}
