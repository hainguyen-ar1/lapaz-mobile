import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository_setting/setting.repository.dart';

import 'splash.bloc.event.dart';
import 'splash.bloc.state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SettingRepository settingRepository = SettingRepository();
  SplashBloc() : super(SplashStateInitial());

  void getAllData() {
    settingRepository.getAllData();
  }
}
