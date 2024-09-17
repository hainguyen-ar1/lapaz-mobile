import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:lapaz/presentation/call_page/call_view.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/time_call_cubit/time_call_cubit.dart';
import 'package:lapaz/presentation/splash/splash.bloc.dart';

import '../cubit/listen.background.call.cubit.dart';
import 'idol_call_view/idol_view_cubit.dart';

class CenterViewCall extends StatelessWidget {
  const CenterViewCall({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerCallCubit, CustomerCallState>(
      buildWhen: (previous, current) =>
          previous != current && previous.callStatus != current.callStatus,
      builder: (context, state) {
        return Scaffold(
          // key: callPageKey,
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              MultiBlocProvider(
                providers: [
                  BlocProvider(
                    lazy: false,
                    create: (context) => IdolCallViewCubit(),
                  ),
                  BlocProvider(
                    lazy: false,
                    create: (context) => ListenBlackgroundCallCubit(
                        firebaseRepo: context.read<FirebaseRepo>(),
                        callId: state.channelName),
                  ),
                ],
                child: CallView(
                  callStatus: state.callStatus,
                ),
              ),
              state.callStatus == CallStatus.end
                  ? const SizedBox()
                  : BlocBuilder<NavbarCubit, NavbarState>(
                      buildWhen: (previous, current) =>
                          previous != current &&
                          previous.showNavBar != current.showNavBar,
                      builder: (context, state) {
                        return state.showNavBar
                            ? Padding(
                                padding: EdgeInsets.only(
                                    top: 24.height, left: 24.width),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 320.height,
                                    ),
                                    WrapDisableMultiClick(
                                        onTap: () {
                                          context
                                              .read<CustomerCallCubit>()
                                              .changeCamera();
                                        },
                                        child: BlocBuilder<CustomerCallCubit,
                                            CustomerCallState>(
                                          buildWhen: (previous, current) =>
                                              previous.cameraOn !=
                                              current.cameraOn,
                                          builder: (context, state) {
                                            return state.cameraOn
                                                ? SvgPicture.asset(
                                                    AssetPath().icCamera,
                                                    width: 64.height,
                                                    height: 64.height,
                                                  )
                                                : SvgPicture.asset(
                                                    AssetPath().icCameraDisable,
                                                    width: 64.height,
                                                    height: 64.height,
                                                  );
                                          },
                                        )),
                                    SizedBox(
                                      height: 16.height,
                                    ),
                                    WrapDisableMultiClick(
                                        onTap: () {
                                          context
                                              .read<CustomerCallCubit>()
                                              .changeMic();
                                        },
                                        child: BlocBuilder<CustomerCallCubit,
                                            CustomerCallState>(
                                          buildWhen: (previous, current) =>
                                              previous.micOn != current.micOn,
                                          builder: (context, state) {
                                            return state.micOn
                                                ? SvgPicture.asset(
                                                    AssetPath().icMic,
                                                    width: 64.height,
                                                    height: 64.height,
                                                  )
                                                : SvgPicture.asset(
                                                    AssetPath().icMicDisable,
                                                    width: 64.height,
                                                    height: 64.height,
                                                  );
                                          },
                                        )),
                                    SizedBox(
                                      height: 16.height,
                                    ),
                                    WrapDisableMultiClick(
                                      onTap: () {
                                        context
                                            .read<CustomerCallCubit>()
                                            .endCall(onError: (errMessage) {
                                          context.read<ErrorCubit>().showDialog(
                                              messageErr: errMessage);
                                        }, onSucess: () {
                                          context
                                              .read<TimeCallCubit>()
                                              .endTimer();
                                          context
                                              .read<CustomerCallCubit>()
                                              .firstStartCallTime = true;
                                          context
                                              .read<NavbarCubit>()
                                              .changePageView(
                                                  type: PageViewType.home);
                                          context
                                              .read<CustomerCallCubit>()
                                              .backHome();
                                          context
                                              .read<NavbarCubit>()
                                              .resetShowNavBar();
                                          context
                                              .read<SplashBloc>()
                                              .getAllData(onDone: () {});
                                        });
                                      },
                                      child: SvgPicture.asset(
                                        AssetPath().icEndCall,
                                        width: 64.height,
                                        height: 64.height,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : const SizedBox();
                      },
                    ),
              BlocBuilder<CustomerCallCubit, CustomerCallState>(
                buildWhen: (previous, current) =>
                    previous.showInteruptCounting !=
                    current.showInteruptCounting,
                builder: (context, state) {
                  if (state.showInteruptCounting) {
                    context.read<CustomerCallCubit>().startInteruptCounting();
                  }
                  return (state.showInteruptCounting)
                      ? const InteruptWaitingView()
                      : const SizedBox();
                },
              )
            ],
          ),
        );
      },
    );
  }
}

class InteruptWaitingView extends StatelessWidget {
  const InteruptWaitingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(
          image: AssetImage(AssetPath().bgrSplash),
          // image: NetworkImage(
          //     'https://img.freepik.com/free-photo/sunset-silhouettes-trees-mountains-generative-ai_169016-29371.jpg'),
          fit: BoxFit.cover,
        )),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 192.height,
                width: 192.height,
                alignment: Alignment.center,
                child: Stack(
                  children: [
                    SvgPicture.asset(AssetPath().circleOutside),
                    Center(
                      child: BlocBuilder<CustomerCallCubit, CustomerCallState>(
                        buildWhen: (previous, current) =>
                            previous.timeInteruptCounting !=
                            current.timeInteruptCounting,
                        builder: (context, state) {
                          return Text(
                            state.timeInteruptCounting.toString(),
                            style: MyTextStyle.weight500With(
                                    size: 96.height, lineHeight: 115.height)
                                .copyWith(color: Colors.white),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 16.height,
              ),
              Text(StringContent.waitingAdminJoin.text,
                  style: MyTextStyle.weight500With(
                          size: 18.height, lineHeight: 24.height)
                      .copyWith(color: Colors.white)),
              const SizedBox(
                height: 8,
              ),
              Text(StringContent.waitAndSmile.text,
                  style: MyTextStyle.weight500With(
                          size: 16.height, lineHeight: 20.height)
                      .copyWith(color: Colors.white)),
            ],
          ),
        )

        // child: Image.asset(
        //   AssetPath().bgrSplash,
        //   fit: BoxFit.cover,
        // ),
        );
  }
}
