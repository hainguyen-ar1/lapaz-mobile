import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:repository_setting/setting.repository.dart';

import 'splash.bloc.state.dart';

class SplashBloc extends Cubit<SplashState> {
  SettingRepository settingRepository = SettingRepository();
  SplashBloc() : super(const SplashState(splashStatus: SplashStatus.initial));

  Future<void> getAllData() async {
    if (!kIsWeb) {
      emit(state.copyWith(splashStatus: SplashStatus.loading));
      var appDocumentsDirectory = await getApplicationDocumentsDirectory();
      var path = appDocumentsDirectory.path;
      Map<String, String> headerToken = {
        "Token": PrefUtil.getToken() ?? '',
        "Accept": "*/*",
      };
      bool isFirstTime = PrefUtil.getIsFirstDownLoad() ?? true;
      // bool isFirstTime = true;
      // bool isFirstTime = true;
      // bool isFirstTime = PrefUtil.getValue('isFirstTime', true) as bool;
      var settingData =
          await settingRepository.getAllData(headerToken, isFirstTime);
      // PrefUtil.setFirstDownLoad(isFirst: false);
      // PrefUtil.setValue('isFirstTime', false);
      if (settingData?.data != null && settingData!.data!.isNotEmpty) {
        if (settingData.data != null) {
          for (var element in settingData.data!) {
            await Future.delayed(const Duration(milliseconds: 100));
            print('---@ each dowload file ${element.path}');
            var responseFile = await settingRepository.downloadFile(
                element.path ?? '', ((data) async {}));
            var file = File('$path/${element.name}');
            await file.writeAsBytes(
              responseFile,
            );
            PrefUtil.setFirstDownLoad(isFirst: false);
          }
        }
      }
      emit(state.copyWith(splashStatus: SplashStatus.success));
    }
  }
}
