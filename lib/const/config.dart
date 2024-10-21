import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/const/storage.dart'
    if (dart.library.html) 'package:lapaz/data/const/web_storage.dart'
    if (dart.library.io) 'package:lapaz/data/const/storage.dart' as storage;

// TypeUserLogin buildType = TypeUserLogin.admin;
// TypeUserLogin buildType = TypeUserLogin.talent;
// var buildTypeStorage = storage.getBuildType();
// TypeUserLogin buildType = TypeUserLogin.values.firstWhere(
//   (element) => element.name == buildTypeStorage,
//   orElse: () => TypeUserLogin.talent,
// );
// bool isWeb = true;
bool isWeb = false;
TypeUserLogin buildType = TypeUserLogin.tablet;
bool privateMode = false;
// const TypeUserLogin buildType = TypeUserLogin.kitchen;
final Uri homePageUrl =
    Uri.parse("http://policies.tinder.com/community-guidelines/intl/en/");
// const String host = 'https://6364-222-252-21-148.ngrok-free.app/api/v1';
const String host = 'https://v-cast.app/api/v1';
const String hostBase = 'https://v-cast.app';
// const String host = 'https://3.139.77.118/api/v1';
// const String hostBase = 'https://3.139.77.118';

// const String host = 'http://192.168.181.98:3000/api/v1';
// const String appIdAgora = 'dde173f80f0e423b982456dbb05fcb9d';//lapaz
const String appIdAgora = 'b8527a8522074214afb38835cffdec99';//vcast
