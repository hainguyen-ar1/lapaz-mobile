import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/main.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/cubit/listen.status.user.firebase.cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/time_call_cubit/time_call_cubit.dart';
import 'package:lapaz/presentation/share_widget/simple_button_home.dart';

class CenterViewHomePage extends StatelessWidget {
  const CenterViewHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: homePageKey,
      backgroundColor: Colors.transparent,
      body: Center(
        child: Stack(children: [
          Padding(
            padding: EdgeInsets.only(left: 140.width),
            child: Image.asset(
              AssetPath().idolHomeTablet,
              fit: BoxFit.cover,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 29.width,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      SimpleButtonHome(
                        onTap: () {
                          context
                              .read<ListenStatusUserFirebaseCubit>()
                              .callHadGuest();
                          context.read<NavbarCubit>().resetTimer();
                          var userId =
                              context.read<UserRepository>().getUser()?.id;
                          print('---tablet ID: $userId');
                          context.showLoadingDialog(
                            callback: (callback) {
                              context.read<CustomerCallCubit>().startCall(
                                  onError: (errMessage) {
                                    print('----show dialog err on homepage');
                                    callback.pop();
                                    if (context.mounted) {
                                      context
                                          .read<ErrorCubit>()
                                          .showDialog(messageErr: errMessage);
                                    } else {
                                      print('---context homepage not mounted');
                                      callPageKey.currentContext
                                          ?.read<ErrorCubit>()
                                          .showDialog(messageErr: errMessage);
                                    }
                                  },
                                  onSuccess: (channel) {
                                    callback.pop();
                                    print(
                                        '--- start call succes : channel - $channel');
                                    context.read<NavbarCubit>().changePageView(
                                        type: PageViewType.call);
                                    // context.read<TimeCallCubit>().startTimer();
                                  },
                                  tabletId: '$userId');
                            },
                          );

                          // context.read<CustomerCallCubit>().call();
                        },
                        type: TypeSimpButton.orange,
                        content: StringContent.callIdol.jp,
                        content2: StringContent.callIdol.us ?? '',
                        width: 290.width,
                        height: 72.height,
                        icon: Image.asset(
                          AssetPath().icCallIdol,
                          width: 48.width,
                        ),
                        paddingIconText: 8.width,
                        paddingHorizontal: 24.width,
                      ),
                      SizedBox(
                        width: 16.width,
                      ),
                      SimpleButtonHome(
                        onTap: () {
                          context
                              .read<ListenStatusUserFirebaseCubit>()
                              .callHadGuest();
                          context.read<NavbarCubit>().closeMessage();
                          context
                              .read<NavbarCubit>()
                              .changePageView(type: PageViewType.private);
                        },
                        type: TypeSimpButton.red,
                        content: StringContent.privacyMode.text,
                        width: 290.width,
                        height: 72.height,
                        content2: StringContent.privacyMode.us ?? '',
                        icon: Image.asset(
                          AssetPath().icPrivate,
                          width: 48.width,
                        ),
                        paddingIconText: 8.width,
                        paddingHorizontal: 24.width,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 136.height,
                  )
                ],
              ),
              const Spacer(),
              // Image.asset(
              //   AssetPath().banner,
              //   height: 480.height,
              //   width: 360.width,
              // ),
            ],
          ),
        ]),
      ),
    );
  }
}
