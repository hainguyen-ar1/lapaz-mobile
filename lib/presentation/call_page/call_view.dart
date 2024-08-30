import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/call/user_mute.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/call_page/idol_call_view/idol_view.dart';
import 'package:lapaz/presentation/call_page/idol_call_view/vrm_control_cubit/vrm_control_cubit.dart';
import 'package:lapaz/presentation/call_page/waiting_idol_view.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';

class CallView extends StatelessWidget {
  final CallStatus callStatus;
  const CallView({
    super.key,
    required this.callStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: GestureDetector(
            onTap: () {
              print('----tap callll');
            },
            child: BlocBuilder<CustomerCallCubit, CustomerCallState>(
              buildWhen: (previous, current) =>
                  previous.channelName != current.channelName ||
                  previous.listUserInRoom != current.listUserInRoom ||
                  previous.listChange != current.listChange ||
                  previous.wasOnTheCall != current.wasOnTheCall,
              builder: (context, state) {
                return
                    // BlocProvider(
                    //   create: (context) => IdolCallViewCubit(),
                    //   child: GestureDetector(
                    //     onTap: () {
                    //       context.read<NavbarCubit>().touchShowNavBar();
                    //       print('----toucher idol');
                    //     },
                    //     child: Container(
                    //         height: double.infinity,
                    //         width: double.infinity,
                    //         // color: Colors.red,
                    //         child: const IdolVrmCallView()),
                    //   ),
                    // );
                    _remoteVideo(
                  engine: context.read<CustomerCallCubit>().callRepo.engine,
                  streamTalking:
                      context.read<CustomerCallCubit>().callRepo.isTalking,
                  volumePartnerTalking: context
                      .read<CustomerCallCubit>()
                      .callRepo
                      .volumePartnerTalking,
                  userRemoteMute:
                      context.read<CustomerCallCubit>().callRepo.userRemoteMute,
                  channel: state.channelName,
                  hadPartnerInRoom: state.listUserInRoom.isNotEmpty,
                  callStatus: callStatus,
                  wasOnTheCall: state.wasOnTheCall,
                  touch: () {
                    context.read<NavbarCubit>().touchShowNavBar();
                  },
                );
              },
            ),
          ),
        ),
        callStatus == CallStatus.connected
            ? BlocBuilder<NavbarCubit, NavbarState>(
                buildWhen: (previous, current) =>
                    previous != current &&
                    previous.showNavBar != current.showNavBar,
                builder: (context, state) {
                  return state.showNavBar
                      ? StreamBuilder<int?>(
                          stream: context
                              .read<CustomerCallCubit>()
                              .callRepo
                              .userLocalUid,
                          builder: (context, snapshot) {
                            return Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 24, left: 24),
                                child: SizedBox(
                                  width: 240.width,
                                  height: 150.height,
                                  child: Center(
                                      child: ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(24.height),
                                    child: AgoraVideoView(
                                      controller: VideoViewController(
                                        rtcEngine: context
                                            .read<CustomerCallCubit>()
                                            .callRepo
                                            .engine,
                                        canvas: const VideoCanvas(uid: 0),
                                        // canvas: VideoCanvas(
                                        //     uid: snapshot.data ?? 1),
                                      ),
                                    ), // your widget
                                  )),
                                ),
                              ),
                            );
                          })
                      : const SizedBox();
                },
              )
            : const SizedBox(),
      ],
    );
  }

  // Display remote user's video
  Widget _remoteVideo(
      {required bool hadPartnerInRoom,
      required RtcEngine engine,
      required bool wasOnTheCall,
      required String channel,
      required VoidCallback touch,
      required CallStatus callStatus,
      required Stream<int?> volumePartnerTalking,
      required Stream<MicUserUid?> userRemoteMute,
      required Stream<bool?> streamTalking}) {
    var roomInt = int.tryParse(channel);
    // if (true) {

    return Stack(children: [
      GestureDetector(
        onTap: () {
          print('----tap in remote video $channel $hadPartnerInRoom');
          touch();
        },
        child: BlocProvider(
          lazy: false,
          create: (context) => VrmControlCubit(
              callRepo: context.read<CustomerCallCubit>().callRepo,
              roomId: roomInt ?? 0),
          // child: Container(
          //   width: double.infinity,
          //   height: double.infinity,
          //   color: Colors.blue,
          // ),
          child: IdolVrmCallView(
            streamTalking: streamTalking,
            volumePartnerTalking: volumePartnerTalking,
            userRemoteMute: userRemoteMute,
          ),
        ),

        // child: BlocProvider(
        //   create: (context) => IdolCallViewCubit(),
        //   child: IdolVrmCallView(streamTalking: streamTalking),
        // )

        // AgoraVideoView(
        //   controller: VideoViewController.remote(
        //     rtcEngine: engine,
        //     canvas: VideoCanvas(uid: remoteUid),
        //     connection: RtcConnection(channelId: channel),
        //   ),
        // ),
      ),
      if (!hadPartnerInRoom)
        GestureDetector(
          onTap: () {
            touch();
          },
          child: WaitingIdol(
            callStatus: callStatus,
            hadPartnerInRoom: hadPartnerInRoom,
            wasOnTheCall: wasOnTheCall,
          ),
        )
    ]);
  }
}
