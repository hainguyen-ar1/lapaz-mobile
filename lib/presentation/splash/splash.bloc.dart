import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:repository_setting/setting.repository.dart';

import 'splash.bloc.state.dart';

class SplashBloc extends Cubit<SplashState> {
  SettingRepository settingRepository = SettingRepository();
  SplashBloc()
      : super(const SplashState(
            splashStatus: SplashStatus.initial,
            totalDowload: -1,
            currentDowload: 0)) {
    // getAllData();
  }
  reInitialStateDownload() {
    emit(
      state.copyWith(
        totalDowload: -1,
        currentDowload: 0,
      ),
    );
  }

  Future<void> testDownload() async {
    var appDocumentsDirectory = await getApplicationDocumentsDirectory();
    var path = appDocumentsDirectory.path;
    await settingRepository.downloadFile(
        'https://lapaz-bucket.s3.us-east-2.amazonaws.com/talent_4/Screenshot%20from%202024-08-07%2015-25-54.png',
        ((data) async {
      var file = File('$path/lacuauaa.png');
      await file.writeAsBytes(
        data,
      );
      emit(state.copyWith(
        currentDowload: state.currentDowload + 1,
      ));
    }));
  }

  Future<void> getAllData({required Function onDone}) async {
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
      // bool isFirstTime = PrefUtil.getValue('isFirstTime', true) as bool;
      var settingData =
          await settingRepository.getAllData(headerToken, isFirstTime);
      // PrefUtil.setFirstDownLoad(isFirst: false);
      // PrefUtil.setValue('isFirstTime', false);
      emit(state.copyWith(
          splashStatus: SplashStatus.loading,
          totalDowload: settingData?.data?.length ?? 0));
      if (settingData?.data == null ||
          (settingData?.data != null && settingData!.data!.isEmpty)) {
        emit(state.copyWith(splashStatus: SplashStatus.success));
        onDone();
      }
      if (settingData?.data != null && settingData!.data!.isNotEmpty) {
        if (settingData.data != null) {
          for (var element in settingData.data!) {
            await Future.delayed(const Duration(milliseconds: 100));
            print('---@ each dowload file ${element.path}');
            await settingRepository.downloadFile(element.path ?? '',
                ((data) async {
              var file = File('$path/${element.name}');
              await file.writeAsBytes(
                data,
              );
              emit(state.copyWith(
                currentDowload: state.currentDowload + 1,
              ));
              if (state.currentDowload == state.totalDowload &&
                  state.totalDowload != -1) {
                PrefUtil.setFirstDownLoad(isFirst: false);
                emit(state.copyWith(splashStatus: SplashStatus.success));
                onDone();
              }
            }));
          }
        }
      }
    }
  }
}
