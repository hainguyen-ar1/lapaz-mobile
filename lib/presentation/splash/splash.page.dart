import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:path_provider/path_provider.dart';

import 'splash.bloc.dart';
import 'splash.bloc.state.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with WidgetsBindingObserver {
  // bool isActiveCall = false;
  @override
  void initState() {
    // WidgetsBinding.instance.addObserver(this);
    super.initState();
    // UniLink.initUniLinks(context);
  }

  @override
  void dispose() {
    // WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> copyAssetToLocal(String assetPath, String fileName) async {
    try {
      // Đọc dữ liệu từ file trong assets
      final byteData = await rootBundle.load(assetPath);

      // Lấy thư mục tạm thời của thiết bị
      // final directory = await getTemporaryDirectory();
      var appDocumentsDirectory = await getApplicationDocumentsDirectory();
      var path = appDocumentsDirectory.path;
      final file = File('$path/$fileName');

      // Ghi dữ liệu vào file mới
      await file.writeAsBytes(byteData.buffer
          .asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

      print('File saved to ${file.path}');
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state.splashStatus == SplashStatus.loading) {
          context.read<LoadingCubit>().makeLoading(seconds: 100);
        } else {
          context.read<LoadingCubit>().makeNoneLoading();
        }
      },
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset(
            AssetPath().bgrSplash,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.resumed:
        break;
      case AppLifecycleState.detached:
        break;
      default:
    }
  }
}
