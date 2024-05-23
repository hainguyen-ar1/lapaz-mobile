import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/assets/image.asset.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/component/error/error.cubit.state.dart';
import 'package:lapaz/const/component/error/error.dialog.dart';
import 'package:lapaz/const/dialog/dialog_show_info.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/main.dart';
import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';
import 'package:lapaz/router/router.path.dart';
import 'package:lapaz/router/router.main.dart';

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

              context.push(MainRouterPath.routerHomePage);
              break;
            case AuthenticationStatus.unauthenticated:
              context.push(MainRouterPath.routerLogin);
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
