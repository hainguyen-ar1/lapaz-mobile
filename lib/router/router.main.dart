import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/data/repositories/tablet_chat_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation/cubit/firebase_single_cubit/firebase_single_cubit.dart';
import 'package:lapaz/presentation/cubit/listen.background.image.cubit.dart';
import 'package:lapaz/presentation/cubit/listen.status.user.firebase.cubit.dart';
import 'package:lapaz/presentation/home_page/home.page.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/time_call_cubit/time_call_cubit.dart';
import 'package:lapaz/presentation/login/login.page.dart';
import 'package:lapaz/presentation/login/login_admin.page.dart';
import 'package:lapaz/presentation/login/login_cubit/login_cubit.dart';
import 'package:lapaz/presentation/login/login_kitchen.page.dart';
import 'package:lapaz/presentation/login/login_web.page.dart';
import 'package:lapaz/presentation/splash/splash.bloc.dart';
import 'package:lapaz/presentation/splash/splash.page.dart';
import 'package:lapaz/presentation_admin/home_page_admin/admin_home_page.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol.page.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/listen_all_tablet/listen.all.tablet.cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';
import 'package:lapaz/presentation_idol/home_page_idol/home_page_idol.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/get_user_web_cubit/get_user_web_cubit.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/home_page.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';
import 'package:lapaz/router/fake_order.page.dart';
import 'package:lapaz/router/router.path.dart';
import 'package:rxdart/rxdart.dart';
import 'package:lapaz/data/const/storage.dart'
    if (dart.library.html) 'package:lapaz/data/const/web_storage.dart'
    if (dart.library.io) 'package:lapaz/data/const/storage.dart' as storage;

import '../presentation_idol/home_page_idol/menu_talent_cubit/menu_talent_cubit.dart';

final GlobalKey<NavigatorState> keyRouter = GlobalKey<NavigatorState>();
final router = GoRouter(
  observers: [MyNavigatorObserver()],
  navigatorKey: keyRouter,
  routes: [
    GoRoute(
      path: '/',
      // parentNavigatorKey: keyRouter,
      builder: (context, state) {
        return const SplashPage();
      },
    ),
    //LOGIN
    GoRoute(
      path: MainRouterPath.routerLogin,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) => BlocProvider(
        create: (context) => LoginCubit(
            authenticationRepository: context.read<AuthenticationRepository>()),
        child: const LoginPage(),
      ),
    ),
    GoRoute(
      path: MainRouterPath.routerLoginIdol,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) {
        if (buildType == TypeUserLogin.talent) {
          storage.saveCurrentPath(path: MainRouterPath.routerLoginIdol);
        } else {
          if (storage.getToken() == null) {
            buildType = TypeUserLogin.talent;
            storage.saveBuildType(buildType: buildType.name);
          } else {
            notRoleRedirect(context);
          }
        }
        return BlocProvider(
          create: (context) => LoginCubit(
              authenticationRepository:
                  context.read<AuthenticationRepository>()),
          child: const LoginIdolPage(),
        );
      },
    ),
    GoRoute(
      path: MainRouterPath.routerLoginAdmin,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) {
        if (buildType == TypeUserLogin.admin) {
          storage.saveCurrentPath(path: MainRouterPath.routerLoginAdmin);
        } else {
          if (storage.getToken() == null) {
            buildType = TypeUserLogin.admin;
            storage.saveBuildType(buildType: buildType.name);
          } else {
            notRoleRedirect(context);
          }
        }
        return BlocProvider(
          create: (context) => LoginCubit(
              authenticationRepository:
                  context.read<AuthenticationRepository>()),
          child: const LoginAdminPage(),
        );
      },
    ),
    GoRoute(
      path: MainRouterPath.routerLoginKitchen,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) {
        if (buildType == TypeUserLogin.kitchen) {
          storage.saveCurrentPath(path: MainRouterPath.routerLoginKitchen);
        } else {
          if (storage.getToken() == null) {
            buildType = TypeUserLogin.kitchen;
            storage.saveBuildType(buildType: buildType.name);
          } else {
            notRoleRedirect(context);
          }
        }
        return BlocProvider(
          create: (context) => LoginCubit(
              authenticationRepository:
                  context.read<AuthenticationRepository>()),
          child: const LoginKitchenPage(),
        );
      },
    ),

    //HOME
    GoRoute(
      path: MainRouterPath.routerHomePage,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) => RepositoryProvider(
        lazy: false,
        create: (context) => CallRepo(),
        child: RepositoryProvider(
          create: (context) => TabletChatRepo(),
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                lazy: false,
                create: (context) => CustomerCallCubit(
                  callRepo: context.read<CallRepo>(),
                  onStartTimer: () {
                    context.read<TimeCallCubit>().startTimer();
                  },
                  onEndTimer: () {
                    context.read<TimeCallCubit>().endTimer();
                    // context.read<CustomerCallCubit>().firstStartCallTime = true;
                  },
                  onEndCall: () {
                    context
                        .read<NavbarCubit>()
                        .changePageView(type: PageViewType.home);
                    // context.read<CustomerCallCubit>().backHome();
                    context.read<NavbarCubit>().resetShowNavBar();
                    context.read<SplashBloc>().getAllData(onDone: () {});
                  },
                  idolCallSessionStream:
                      context.read<FirebaseSingleCubit>().idolCallSessionStream,
                  statusCallSession: context
                      .read<FirebaseSingleCubit>()
                      .statusCallSessionStream,
                  contextJoinCall: context,
                  roomId: context
                          .read<UserRepository>()
                          .getUser()
                          ?.callRoomTablet
                          ?.id ??
                      0,

                  // contextJoinCall: () {
                  //   // context.read<NavbarCubit>().resetTimer();
                  //   var roomId = context
                  //           .read<UserRepository>()
                  //           .getUser()
                  //           ?.callRoomTablet
                  //           ?.id ??
                  //       0;
                  //   print('---channelName join call: $roomId');
                  //   context.read<CustomerCallCubit>().checkCall();
                  //   // context.showLoadingDialog(
                  //   //   callback: (callback) async {
                  //   //     // await context
                  //   //     //     .read<ListenStatusUserFirebaseCubit>()
                  //   //     //     .callHadGuest();
                  //   //     context.read<CustomerCallCubit>().customerJoinCall(
                  //   //           onError: (errMessage) {
                  //   //             print('----show dialog err on homepage');
                  //   //             callback.pop();
                  //   //           },
                  //   //           onSuccess: (channel) {
                  //   //             callback.pop();
                  //   //             print(
                  //   //                 '--- start call succes : channel - $channel');
                  //   //             context
                  //   //                 .read<NavbarCubit>()
                  //   //                 .changePageView(type: PageViewType.call);
                  //   //             // context.read<TimeCallCubit>().startTimer();
                  //   //           },
                  //   //           roomId: roomId.toString(),
                  //   //         );
                  //   //   },
                  //   // );
                  // },
                ),
                // create: (context) => CustomerCallCubit(callRepo: CallRepo()),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => TabletConversationCubit(
                    currentUserId:
                        context.read<UserRepository>().getUser()?.id ?? 0,
                    tabletChatRepo: context.read<TabletChatRepo>()),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => RecordTabletCubit(),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => ListenStatusUserFirebaseCubit(
                    currentUserId:
                        context.read<UserRepository>().getUser()?.id ?? 0,
                    firebaseRepo: context.read<FirebaseRepo>(),
                    authenticationRepository:
                        context.read<AuthenticationRepository>()),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => ListenBlackgroundImageCubit(
                    firebaseRepo: context.read<FirebaseRepo>()),
              ),
            ],
            child: const HomePage(),
          ),
        ),
      ),
    ),
    GoRoute(
      path: MainRouterPath.routerHomePageIdol,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) {
        if (buildType == TypeUserLogin.talent) {
          storage.saveCurrentPath(path: MainRouterPath.routerHomePageIdol);
        } else {
          notRoleRedirect(context);
        }
        return MultiRepositoryProvider(
          providers: [
            RepositoryProvider(
              lazy: false,
              create: (context) => CallRepo(),
            ),
            RepositoryProvider(
              lazy: false,
              create: (context) => IdolRepo(),
            ),
          ],
          child: MultiBlocProvider(
            providers: [
              // BlocProvider(
              //   create: (context) => CallIdolCubit(
              //     callRepo: context.read<CallRepo>(),
              //   ),
              //   // create: (context) => CustomerCallCubit(callRepo: CallRepo()),
              // ),
              BlocProvider(
                lazy: false,
                create: (context) => MenuTalentCubit(),
              ),
              // BlocProvider(
              //   lazy: false,
              //   create: (context) =>
              //       SwitchTableCubit(idolRepo: context.read<IdolRepo>()),
              // ),
            ],
            child: const TalentHomePage(),
          ),
        );
      },
    ),
    GoRoute(
      path: MainRouterPath.routerHomePageAdmin,
      // parentNavigatorKey: keyRouter,
      builder: (context, state) {
        if (buildType == TypeUserLogin.admin) {
          storage.saveCurrentPath(path: MainRouterPath.routerHomePageAdmin);
        } else {
          notRoleRedirect(context);
        }
        return RepositoryProvider(
          create: (context) => AdminRepo(),
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                lazy: false,
                create: (context) => MenuAdminCubit(),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => TabletAdminCubit(),
              ),
            ],
            child: const AdminHomePage(),
          ),
        );
      },
    ),
    GoRoute(
        path: MainRouterPath.routerHomePageKitchen,
        // parentNavigatorKey: keyRouter,
        builder: (context, state) {
          // SchedulerBinding.instance.addPostFrameCallback((_) {
          print('----buildTypem in homepagekitchen: $buildType');
          if (buildType == TypeUserLogin.kitchen) {
            storage.saveCurrentPath(path: MainRouterPath.routerHomePageKitchen);
          } else {
            notRoleRedirect(context);
          }
          // });

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                lazy: false,
                create: (context) => MenuKitchenCubit(),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => GetUserWebCubit(),
              ),
            ],
            child: const HomePageKitchen(),
          );
        }),
    GoRoute(
      path: '/fakeOrder',
      builder: (context, state) {
        return const FakeOrderPage();
      },
    ),
    GoRoute(
        path: MainRouterPath.routerIdolCallPage,
        // parentNavigatorKey: keyRouter,
        builder: (context, state) {
          if (buildType == TypeUserLogin.talent) {
            storage.saveCurrentPath(path: MainRouterPath.routerIdolCallPage);
          } else {
            notRoleRedirect(context);
          }
          // var extra = state.extra as IdolCallExtra;
          var extra = IdolCallExtra.fromJson('${state.queryParams['extra']}');
          var encodedToken = state.queryParams['agoraToken'] as String;
          print('---encoded Token: $encodedToken');
          var decodeToken = Uri.decodeComponent(encodedToken);
          print('---decode Token: $decodeToken');

          extra = extra.copyWith(agoraToken: decodeToken);
          var zoneId = state.queryParams['zone'] as String;
          return MultiRepositoryProvider(
            providers: [
              RepositoryProvider(
                lazy: false,
                create: (context) => CallRepo(),
              ),
              RepositoryProvider(
                lazy: false,
                create: (context) => IdolRepo(),
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  lazy: false,
                  create: (context) => CallIdolCubit(
                    onEndCall: () {
                      context.pop();
                    },
                    callRepo: context.read<CallRepo>(),
                    extra: extra,
                    onStartTimer: () {
                      context.read<TimeCallCubit>().startTimer();
                    },
                    onEndTimer: () {
                      context.read<TimeCallCubit>().endTimer();
                    },
                  ),
                  // create: (context) => CustomerCallCubit(callRepo: CallRepo()),
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) => ManagerIdolCubit(
                    tabletId: extra.tabletId,
                    idolRepo: context.read<IdolRepo>(),
                    zoneId: zoneId,
                    userRepository: context.read<UserRepository>(),
                  ),
                ),
                // BlocProvider(
                //   lazy: false,
                //   create: (context) =>
                //       SwitchTableCubit(idolRepo: context.read<IdolRepo>()),
                // ),
                BlocProvider(
                    lazy: false,
                    create: (context) => ListenAllTabletCubit(
                          idolRepo: context.read<IdolRepo>(),
                          userRepository: context.read<UserRepository>(),
                        ))
              ],
              child: IdolCallPage(
                extra: extra,
                zoneId: zoneId,
              ),
            ),
          );
        }),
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

  String? get lastRoute {
    if (listRoute.isNotEmpty) {
      return listRoute.last;
    }
    return null;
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

void notRoleRedirect(BuildContext context) {
  // context.pop();
  var path = storage.getCurrentPath();
  print('---not role redirect: $path');
  context.go(path ?? '/');
  // keyRouter.currentContext?.push(path ?? '/');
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
