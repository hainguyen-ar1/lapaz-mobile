import 'package:models/models.dart';
import 'package:service_setting/setting.service.dart';

class SettingRepository {
  final SettingService _settingService;

  SettingRepository({SettingService? settingService})
      : _settingService = settingService ?? SettingService();

  void getAllData() {
    _settingService.getAllData();
  }
}
