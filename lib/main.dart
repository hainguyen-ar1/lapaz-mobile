import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/component/connectivity/connectivity.wrapper.dart';
import 'package:lapaz/const/component/error/error.wrapper.dart';
import 'package:lapaz/const/component/loading/loading.wrapper.dart';
import 'package:lapaz/data/const/share_alice.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';
import 'package:lapaz/router/router.main.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ShareAlice.alice;
  await PrefUtil.init();
  final authenticationRepository = AuthenticationRepository();
  runApp(MyApp(authenticationRepository));
  authenticationRepository.logInWithToken();
}

class MyApp extends StatelessWidget {
  final AuthenticationRepository authenticationRepository;
  const MyApp(this.authenticationRepository, {super.key});

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context).platformBrightness == Brightness.dark;
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authenticationRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthenticationBloc(
              authenticationRepository: authenticationRepository,
            ),
          ),
          BlocProvider(create: (_) => NavbarCubit()),
        ],
        child: ConnectivityWrapper(
          child: ErrorWrapper(
            child: LoadingWrapper(
              child: MaterialApp.router(
                debugShowCheckedModeBanner: false,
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
    );
  }
}
