import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/data/const/share_alice.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/home_page/home.page.dart';
import 'package:lapaz/presentation/login/login.page.dart';
import 'package:lapaz/presentation/login/login_cubit/login_cubit.dart';
import 'package:lapaz/presentation/login/login_web.page.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';
import 'package:lapaz/presentation/order/order.page.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/splash/splash.page.dart';
import 'package:lapaz/presentation_idol/home_page_idol/home_page_idol.dart';
import 'package:lapaz/router/router.path.dart';
import 'package:rxdart/rxdart.dart';

final router = GoRouter(
  observers: [MyNavigatorObserver()],
  navigatorKey: ShareAlice.alice.getNavigatorKey(),
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashPage()),
    //LOGIN
    GoRoute(
      path: MainRouterPath.routerLogin,
      builder: (context, state) => BlocProvider(
        create: (context) => LoginCubit(
            authenticationRepository: context.read<AuthenticationRepository>()),
        child: const LoginPage(),
      ),
    ),
    GoRoute(
      path: MainRouterPath.routerLoginIdol,
      builder: (context, state) => BlocProvider(
        create: (context) => LoginCubit(
            authenticationRepository: context.read<AuthenticationRepository>()),
        child: const LoginIdolPage(),
      ),
    ),
    //HOME
    GoRoute(
      path: MainRouterPath.routerHomePage,
      builder: (context, state) => RepositoryProvider(
        lazy: false,
        create: (context) => CallRepo(),
        child: BlocProvider(
          create: (context) => CustomerCallCubit(
            callRepo: context.read<CallRepo>(),
          ),
          // create: (context) => CustomerCallCubit(callRepo: CallRepo()),
          child: const HomePage(),
        ),
      ),
    ),
    GoRoute(
      path: MainRouterPath.routerHomePageIdol,
      builder: (context, state) => RepositoryProvider(
        lazy: false,
        create: (context) => CallRepo(),
        child: BlocProvider(
          create: (context) => CustomerCallCubit(
            callRepo: context.read<CallRepo>(),
          ),
          // create: (context) => CustomerCallCubit(callRepo: CallRepo()),
          child: const HomePageIdol(),
        ),
      ),
    ),

    GoRoute(
      path: MainRouterPath.routerOrderPage,
      builder: (context, state) => MultiBlocProvider(
        providers: [
          BlocProvider(
            lazy: false,
            create: (context) => MenuCubit(),
          ),
          BlocProvider(
            create: (context) => ReceptionCubit(),
          ),
        ],
        child: const OrderPage(),
      ),
    ),

    // GoRoute(
    //   path: MainRouterPath.routerPasswordCreate,
    //   builder: (context, state) => MultiBlocProvider(
    //     providers: [
    //       BlocProvider(
    //         create: (context) {
    //           var listData = state.extra;
    //           var otp = '';
    //           var email = '';
    //           if (listData is List &&
    //               listData.isNotEmpty &&
    //               listData[0] is String) {
    //             otp = listData[0]!;
    //           }
    //           if (listData is List &&
    //               listData.length > 1 &&
    //               listData[1] is String) {
    //             email = listData[1]!;
    //           }
    //           return PasswordCreateCubit(
    //               context.read<AuthenticationRepository>(),
    //               otp: otp,
    //               email: email);
    //         },
    //       ),
    //     ],
    //     child: const PasswordCreatePage(),
    //   ),
    // ),
  ],
);

class MyNavigatorObserver extends NavigatorObserver {
  static var listRoute = <String>[];
  static final BehaviorSubject<String> currentRouter =
      BehaviorSubject<String>();

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    listRoute.add(route.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didPush route ${listRoute.join(',')}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    listRoute.remove(route.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didPop route ${listRoute.join(',')}');
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    listRoute.remove(route.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didRemove route ${listRoute.join(',')}');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    listRoute.remove(oldRoute?.settings.name ?? '');
    listRoute.add(newRoute?.settings.name ?? '');
    if (listRoute.isNotEmpty) {
      currentRouter.add(listRoute.last);
    }
    print('didReplace route ${listRoute.join(',')}');
  }
}

extension RouterMain on BuildContext {
  void popUntilPath(String routePath) {
    final router = GoRouter.of(this);
    while (router.location != routePath) {
      if (!router.canPop()) {
        return;
      }

      debugPrint('Popping ${router.location}');
      router.pop();
    }
  }
}
