import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/assets/image.asset.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/component/error/error.cubit.state.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/dialog/dialog_show_info.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/main.dart';
import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';
import 'package:lapaz/presentation/splash/splash.bloc.dart';
import 'package:lapaz/router/router.path.dart';
import 'package:lapaz/router/router.main.dart';
import 'package:path_provider/path_provider.dart';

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
    return BlocListener<ErrorCubit, ErrorState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == ErrorStatus.showing) {
          showDialog(
            context: context,
            builder: (context) => DialogShowInfo(
              content: state.messageErr,
              onAccept: () {
                context.read<ErrorCubit>().closeDialog();
              },
            ),
          );
        }
      },
      child: BlocListener<AuthenticationBloc, AuthenticationState>(
        listenWhen: (previous, current) =>
            previous != current || previous.status != current.status,
        listener: (context, state) async {
          switch (state.status) {
            case AuthenticationStatus.authenticated:
              context.popUntilPath('/');
              // var token = await MySharedPreferences.getToken();
              // context.push(MainRouterPath.routerHomePage);
              context.read<SplashBloc>().getAllData();
              copyAssetToLocal('assets/index.html', 'index.html');

              switch (buildType) {
                case TypeUserLogin.tablet:
                  context.push(MainRouterPath.routerHomePage);
                  break;
                case TypeUserLogin.admin:
                  context.push(MainRouterPath.routerHomePageAdmin);
                  break;
                case TypeUserLogin.talent:
                  context.push(MainRouterPath.routerHomePageIdol);
                  break;
                case TypeUserLogin.kitchen:
                  context.push(MainRouterPath.routerHomePageKitchen);
                  break;
              }

              break;
            case AuthenticationStatus.unauthenticated:
              switch (buildType) {
                case TypeUserLogin.tablet:
                  context.push(MainRouterPath.routerLogin);
                  break;
                case TypeUserLogin.admin:
                  context.push(MainRouterPath.routerLoginAdmin);
                  break;
                case TypeUserLogin.talent:
                  context.push(MainRouterPath.routerLoginIdol);
                  break;
                case TypeUserLogin.kitchen:
                  context.push(MainRouterPath.routerLoginKitchen);
                  break;
              }

              break;
            default:
          }
        },
        child: Scaffold(
          key: navigatorKey,
          body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(MyImageAsset.backgroundSplash),
                    fit: BoxFit.cover),
              ),
              child: const Center(child: Text('SPLASH'))),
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
