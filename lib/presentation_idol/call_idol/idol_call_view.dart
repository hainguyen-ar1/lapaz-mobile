import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';

class IdolCallView extends StatelessWidget {
  final bool inCalling;
  const IdolCallView({super.key, required this.inCalling});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: StreamBuilder<int?>(
              stream: context.read<CallIdolCubit>().callRepo.viewPartner,
              builder: (context, snapshot) {
                print('----partner join: ${snapshot.data}');
                return GestureDetector(
                  onTap: () {
                    print('----tap callll');
                  },
                  child: BlocBuilder<CallIdolCubit, CallIdolState>(
                    buildWhen: (previous, current) =>
                        previous != current &&
                        previous.channelName != current.channelName,
                    builder: (context, state) {
                      print(
                          '----build remote video ${state.channelName} ${snapshot.data}');
                      return state.channelName.isNotEmpty
                          ? _remoteVideoIdol(
                              engine:
                                  context.read<CallIdolCubit>().callRepo.engine,
                              // channel: '12',
                              channel: state.channelName,
                              // remoteUid: buildType.index,
                              remoteUid: snapshot.data ?? 0,
                              touch: () {
                                // context.read<NavbarCubit>().touchShowNavBar();
                              },
                            )
                          : Container(
                              height: 100,
                              width: 200,
                              color: Colors.red,
                              child: Text('null channel & viewpartner'),
                            );
                      // return _remoteVideoIdol(
                      //   engine: context.read<CallIdolCubit>().callRepo.engine,
                      //   channel: '4',
                      //   // channel: state.channelName,
                      //   remoteUid: snapshot.data ?? 0,
                      //   inCalling: inCalling,
                      //   touch: () {
                      //     // context.read<NavbarCubit>().touchShowNavBar();
                      //   },
                      // );
                    },
                  ),
                );
              }),
        ),
        StreamBuilder<int?>(
            stream: context.read<CallIdolCubit>().callRepo.viewCurrent,
            builder: (context, snapshot) {
              print('---current view id: ${snapshot.data}  ');
              return Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(top: 24, left: 24),
                  child: SizedBox(
                    width: 240,
                    height: 150,
                    child: Center(
                        child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: AgoraVideoView(
                        controller: VideoViewController(
                          rtcEngine:
                              context.read<CallIdolCubit>().callRepo.engine,
                          // canvas: VideoCanvas(uid: 0),
                          canvas: const VideoCanvas(uid: 0),
                        ),
                      ), // your widget
                    )),
                  ),
                ),
              );
            })
      ],
    );
  }

  Widget _remoteVideoIdol({
    required int remoteUid,
    required RtcEngine engine,
    required String channel,
    required VoidCallback touch,
  }) {
    if (remoteUid != 0) {
      return GestureDetector(
        onTap: () {
          print('----tap in remote video $channel $remoteUid');
          touch();
        },
        child: AgoraVideoView(
          controller: VideoViewController.remote(
            rtcEngine: engine,
            canvas: VideoCanvas(uid: remoteUid),
            connection: RtcConnection(channelId: channel),
          ),
        ),
      );
    } else {
      return GestureDetector(
        onTap: () {
          touch();
        },
        child: Container(
          height: 200,
          width: 200,
          color: Colors.blue,
        ),
        // child: WaitingIdol(
        //   showButtonBackToHome: !inCalling,
        // ),
      );
    }
  }
}
