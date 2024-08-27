import 'package:models/response/setting.file.response.dart';
import 'package:service_setting/setting.service.dart';

class SettingRepository {
  final SettingService _settingService;

  SettingRepository({SettingService? settingService})
      : _settingService = settingService ?? SettingService();

  Future<SettingFileResponse?> getAllData(
      Map<String, String> headerToken, bool isFirstTime) async {
    return await _settingService.getAllData(headerToken, isFirstTime);
  }

  Future<List<int>> downloadFile(
      String path, Function(List<int>) callBack) async {
    return await _settingService.getByteFromLink(
        route: path, callBack: callBack);
  }
}
