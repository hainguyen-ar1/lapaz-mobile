import 'dart:io';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/component/connectivity/connectivity.wrapper.dart';
import 'package:lapaz/const/component/error/error.wrapper.dart';
import 'package:lapaz/const/component/loading/loading.wrapper.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/data/services/override_handshake.dart';
import 'package:lapaz/presentation/cubit/firebase_single_cubit/firebase_single_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/splash/authentication/authentication_cubit/authentication_cubit.dart';
// import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';
import 'package:lapaz/presentation/splash/splash.bloc.dart';
import 'package:lapaz/router/router.main.dart';
import 'package:lapaz/router/router.path.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/url_strategy.dart';
import 'package:path_provider/path_provider.dart';
// import 'dart:html' as html;
import 'package:lapaz/data/const/storage.dart'
    if (dart.library.html) 'package:lapaz/data/const/web_storage.dart'
    if (dart.library.io) 'package:lapaz/data/const/storage.dart' as storage;

import 'presentation/home_page/time_call_cubit/time_call_cubit.dart';

// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// final GlobalKey<NavigatorState> homePageKey = GlobalKey<NavigatorState>();
// final GlobalKey<NavigatorState> callPageKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (buildType == TypeUserLogin.tablet && !isWeb) {
    await Firebase.initializeApp();
  } else {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDxUgOlzrVRzdMDKDwN4RQ3ytvYEClSR4w",
        authDomain: "v-cast-e7fb5.firebaseapp.com",
        projectId: "v-cast-e7fb5",
        storageBucket: "v-cast-e7fb5.appspot.com",
        messagingSenderId: "1075267082990",
        appId: "1:1075267082990:web:bd34f33e9ced94b45ff1ff",
        measurementId: "G-VMZ8N9ZR6G",
      ),
    );
    //     await Firebase.initializeApp(
    // options: const FirebaseOptions(
    //     apiKey: "AIzaSyA5fKnB9FmGH9hZ60T-Qf-lUFicO9tkxKQ",
    //     authDomain: "lapaz-e71ed.firebaseapp.com",
    //     projectId: "lapaz-e71ed",
    //     storageBucket: "lapaz-e71ed.appspot.com",
    //     messagingSenderId: "238590770514",
    //     appId: "1:238590770514:web:14ac71b07c58749f4c4e8b",
    //     measurementId: "G-Y07306W7CB"));
  }
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await PrefUtil.init();
  final userRepository = UserRepository();
  final authenticationRepository =
      AuthenticationRepository(userRepository: userRepository);
  final firebaseRepo = FirebaseRepo();
  HttpOverrides.global = MyHttpOverrides();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]).then((_) {
    // configureApp();
    SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.immersiveSticky); // Toàn màn hình
    authenticationRepository.logInWithToken();
    runApp(MyApp(
      authenticationRepository: authenticationRepository,
      firebaseRepo: firebaseRepo,
      userRepository: userRepository,
    ));
  });
}

class MyApp extends StatelessWidget {
  final AuthenticationRepository authenticationRepository;
  final UserRepository userRepository;
  final FirebaseRepo firebaseRepo;
  const MyApp(
      {super.key,
      required this.authenticationRepository,
      required this.userRepository,
      required this.firebaseRepo});

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context).platformBrightness == Brightness.dark;
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authenticationRepository),
        RepositoryProvider.value(value: userRepository),
        RepositoryProvider.value(value: firebaseRepo),
      ],
      child: BlocProvider(
        lazy: false,
        create: (_) => FirebaseSingleCubit(
          firebaseRepo: firebaseRepo,
          authenRepo: authenticationRepository,
        ),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              lazy: false,
              create: (_) => AuthenticationCubit(
                  authenticationRepository: authenticationRepository,
                  contextForAuthen: context),
            ),
            BlocProvider(
              lazy: false,
              create: (context) => NavbarCubit(
                  idolCallSessionStream:
                      context.read<FirebaseSingleCubit>().idolCallSessionStream,
                  userRepository: userRepository),
            ),
            BlocProvider(create: (_) => TimeCallCubit()),
            BlocProvider(create: (_) => SplashBloc()),
          ],
          child: ConnectivityWrapper(
            child: ErrorWrapper(
              child: LoadingWrapper(
                child: GestureDetector(
                  onTap: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                  },
                  child: BlocListener<AuthenticationCubit, AuthenticationState>(
                    listenWhen: (previous, current) =>
                        previous != current &&
                        previous.status != current.status,
                    listener: (context, state) async {
                      print(
                          '---listener authen cubit in main ${state.status.name}');
                      switch (state.status) {
                        case AuthenticationStatus.authenticated:
                          keyRouter.currentContext?.popUntilPath('/');
                          // keyRouter.currentContext?.pop();
                          // var token = await MySharedPreferences.getToken();
                          // context.push(MainRouterPath.routerHomePage);

                          switch (buildType) {
                            case TypeUserLogin.tablet:
                              if (!isWeb) {
                                // await context.read<SplashBloc>().testDownload();
                                await context.read<SplashBloc>().getAllData(
                                    onDone: () {
                                  keyRouter.currentContext
                                      ?.push(MainRouterPath.routerHomePage);
                                });
                                copyAssetToLocal(
                                    'assets/index.html', 'index.html');
                              } else {
                                keyRouter.currentContext
                                    ?.push(MainRouterPath.routerHomePage);
                              }
                              break;
                            case TypeUserLogin.admin:
                              String? lastRoute =
                                  MyNavigatorObserver().lastRoute;
                              if (lastRoute !=
                                  MainRouterPath.routerHomePageAdmin) {
                                keyRouter.currentContext
                                    ?.push(MainRouterPath.routerHomePageAdmin);
                              }
                              break;
                            case TypeUserLogin.talent:
                              String? lastRoute =
                                  MyNavigatorObserver().lastRoute;
                              if (lastRoute !=
                                  MainRouterPath.routerHomePageIdol) {
                                keyRouter.currentContext
                                    ?.push(MainRouterPath.routerHomePageIdol);
                              }
                              break;
                            case TypeUserLogin.kitchen:
                              var getPath = getCurrentPath();
                              print('---@ getPath : $getPath');
                              storage.saveBuildType(
                                  buildType: TypeUserLogin.kitchen.name);
                              String? lastRoute =
                                  MyNavigatorObserver().lastRoute;
                              if (lastRoute !=
                                  MainRouterPath.routerHomePageKitchen) {
                                if (getPath == "/homePageKitchen") {
                                  keyRouter.currentContext?.push(
                                      MainRouterPath.routerHomePageKitchen);
                                } else {
                                  // storage.saveCurrentPath(path: '/homePageKitchen');
                                  // await delay();
                                  // keyRouter.currentContext?.push('/fakeOrder');
                                  // html.window
                                  //     .open('$hostBase/kitchen/orders', '_self');
                                }
                              }
                              break;
                          }

                          break;
                        case AuthenticationStatus.unauthenticated:
                          print('---# on UNauthenticated');
                          keyRouter.currentContext?.popUntilPath('/');
                          print('---buildType when logout: ${buildType.name}');
                          switch (buildType) {
                            case TypeUserLogin.tablet:
                              keyRouter.currentContext
                                  ?.push(MainRouterPath.routerLogin);
                              break;
                            case TypeUserLogin.admin:
                              String? lastRoute =
                                  MyNavigatorObserver().lastRoute;
                              if (lastRoute !=
                                  MainRouterPath.routerLoginAdmin) {
                                keyRouter.currentContext
                                    ?.push(MainRouterPath.routerLoginAdmin);
                              }
                              print('---last route: $lastRoute');
                              break;
                            case TypeUserLogin.talent:
                              String? lastRoute =
                                  MyNavigatorObserver().lastRoute;
                              if (lastRoute != MainRouterPath.routerLoginIdol) {
                                keyRouter.currentContext
                                    ?.push(MainRouterPath.routerLoginIdol);
                              }
                              break;
                            case TypeUserLogin.kitchen:
                              String? lastRoute =
                                  MyNavigatorObserver().lastRoute;
                              if (lastRoute !=
                                  MainRouterPath.routerLoginKitchen) {
                                keyRouter.currentContext
                                    ?.push(MainRouterPath.routerLoginKitchen);
                              }
                              break;
                          }

                          break;
                        default:
                      }
                    },
                    child: MaterialApp.router(
                      debugShowCheckedModeBanner: false,
                      scrollBehavior: const MaterialScrollBehavior().copyWith(
                        dragDevices: {
                          buildType == TypeUserLogin.tablet
                              ? PointerDeviceKind.touch
                              : PointerDeviceKind.mouse,
                          PointerDeviceKind.touch
                        },
                      ),
                      theme: ThemeData(
                          primarySwatch: Colors.blue,
                          fontFamily: 'NotoSansJP',
                          scaffoldBackgroundColor: Colors.white,
                          navigationBarTheme: const NavigationBarThemeData(
                              backgroundColor: Colors.white)),
                      routerConfig: router,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

delay() async {
  await Future.delayed(const Duration(milliseconds: 100));
}

String getCurrentPath() {
  // Sử dụng Uri để phân tích cú pháp URL hiện tại
  // Uri uri = Uri.parse(html.window.location.href);

  // Lấy ra phần path của URI
  return 'uri.path';
}

Future<void> copyAssetToLocal(String assetPath, String fileName) async {
  try {
    final byteData = await rootBundle.load(assetPath);

    var appDocumentsDirectory = await getApplicationDocumentsDirectory();
    var path = appDocumentsDirectory.path;
    final file = File('$path/$fileName');

    await file.writeAsBytes(byteData.buffer
        .asUint8List(byteData.offsetInBytes, byteData.lengthInBytes));

    print('File saved to ${file.path}');
  } catch (e) {
    print('Error: $e');
  }
}
