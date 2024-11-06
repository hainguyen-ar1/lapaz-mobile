import 'dart:math';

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

var rig1 = {
  "head": {
    "y": -0.15484438739153344,
    "x": -0.19353348450999164,
    "z": -0.8555135748218982,
    "width": 125.86770363709144,
    "height": 88.53043127434148,
    "position": {
      "x": 790.4212379455566,
      "y": 284.58182394504547,
      "z": 39.525535106658936
    },
    "normalized": {
      "y": -0.049288499326797804,
      "x": -0.06160362142712786,
      "z": -0.2723184286302463
    },
    "degrees": {
      "y": -8.871929878823604,
      "x": -11.088651856883015,
      "z": -49.01731715344433
    }
  },
  "eye": {"l": 1, "r": 1},
  "brow": 0,
  "pupil": {"x": -0.42645376768241283, "y": -0.9899554980300815},
  "mouth": {
    "x": -0.32811140613638723,
    "y": 0,
    "shape": {"A": 0, "E": 0, "I": 0, "O": 0, "U": 0}
  }
};

var rig2 = {
  "head": {
    "y": 0.1726275484417221,
    "x": -0.38076292094183195,
    "z": 1.172926243624374,
    "width": 130.72716364920177,
    "height": 98.17446432427045,
    "position": {
      "x": 555.2779769897461,
      "y": 332.244930267334,
      "z": 35.2987901866436
    },
    "normalized": {
      "y": 0.05494905529667137,
      "x": -0.12120060202800222,
      "z": 0.3733540191100556
    },
    "degrees": {
      "y": 9.890829953400846,
      "x": -21.8161083650404,
      "z": 67.20372343981
    }
  },
  "eye": {"l": 1, "r": 1},
  "brow": 0,
  "pupil": {"x": 0.36059957387046215, "y": -0.3177202960171916},
  "mouth": {
    "x": -0.4373573279719747,
    "y": 0.7735387810710959,
    "shape": {"A": 1, "E": 0, "I": 0, "O": 0.4, "U": 0.1}
  }
};

var rig3 = {
  "head": {
    "y": -0.3312536023327176,
    "x": -0.18492705489090322,
    "z": -0.12826430336032257,
    "width": 121.99980067405363,
    "height": 100.27589360734598,
    "position": {
      "x": 706.1809158325195,
      "y": 272.99630641937256,
      "z": 35.03050938248634
    },
    "normalized": {
      "y": -0.10544129645649801,
      "x": -0.058864109794627015,
      "z": -0.04082779580406748
    },
    "degrees": {
      "y": -18.97943336216964,
      "x": -10.595539763032862,
      "z": -7.349003244732146
    }
  },
  "eye": {"l": 0, "r": 0.434987479653726},
  "brow": 0,
  "pupil": {"x": -0.6312143977134234, "y": -0.35470911745255074},
  "mouth": {
    "x": -0.18132383417925863,
    "y": 0.979421445522771,
    "shape": {"A": 1, "E": 0, "I": 0, "O": 0.4, "U": 0.1}
  }
};

var listRig = [rig1, rig2, rig3];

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
                                          //change rig
                                          context
                                              .read<CustomerCallCubit>()
                                              .changeRig(
                                                  rigData: listRig[
                                                      Random().nextInt(3)]);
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
