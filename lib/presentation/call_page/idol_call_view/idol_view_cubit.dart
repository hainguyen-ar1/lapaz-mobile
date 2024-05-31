import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:repository_setting/setting.repository.dart';

class IdolCallViewCubit extends Cubit<String> {
  final SettingRepository settingRepository = SettingRepository();
  IdolCallViewCubit() : super('') {
    getPath();
  }

  void getPath() async {
    var appDocumentsDirectory = await getApplicationDocumentsDirectory();
    emit(appDocumentsDirectory.path);
  }
}
