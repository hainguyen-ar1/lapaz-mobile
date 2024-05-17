import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';

enum TypeNavBar { home, staffCall, message, order }

extension ValueOfEnumTypeNavBar on TypeNavBar {
  String get textJP {
    switch (this) {
      case TypeNavBar.home:
        return StringContent.navHome.jp;
      case TypeNavBar.staffCall:
        return StringContent.navStaffCall.jp;
      case TypeNavBar.message:
        return StringContent.navMessage.jp;
      case TypeNavBar.order:
        return StringContent.navOrder.jp;
    }
  }

  String get textENG {
    switch (this) {
      case TypeNavBar.home:
        return StringContent.navHome.us ?? 'HOME';
      case TypeNavBar.staffCall:
        return StringContent.navStaffCall.us ?? 'STAFF CALL';
      case TypeNavBar.message:
        return StringContent.navMessage.us ?? 'MESSAGE';
      case TypeNavBar.order:
        return StringContent.navOrder.us ?? 'ORDER';
    }
  }

  String get iconPath {
    switch (this) {
      case TypeNavBar.home:
        return AssetPath().icHome;
      case TypeNavBar.staffCall:
        return AssetPath().icBell;
      case TypeNavBar.message:
        return AssetPath().icMess;
      case TypeNavBar.order:
        return AssetPath().icOrder;
    }
  }
}
