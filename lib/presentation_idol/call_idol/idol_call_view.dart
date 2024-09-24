import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';

import 'listen_idol_and_motion/listen.idol.and.motion.cubit.dart';
import 'listen_idol_and_motion/listen.idol.and.motion.dart';

class IdolCallView extends StatelessWidget {
  final bool inCalling;
  const IdolCallView({super.key, required this.inCalling});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: GestureDetector(
            onTap: () {
              print('----tap callll');
            },
            child: BlocBuilder<CallIdolCubit, CallIdolState>(
              buildWhen: (previous, current) =>
                  previous.channelName != current.channelName ||
                  previous.tabletIdFirebase != current.tabletIdFirebase ||
                  previous.listChange != current.listChange,
              builder: (context, state) {
                return state.channelName.isNotEmpty
                    ? _remoteVideoIdol(
                        engine: context.read<CallIdolCubit>().callRepo.engine,
                        channel: state.channelName,
                        remoteUid: int.tryParse(state.tabletIdFirebase) ?? 0,
                        touch: () {
                          // context.read<NavbarCubit>().touchShowNavBar();
                        },
                        listUidJoin: state.listUserInRoom,
                      )
                    : Container(
                        height: 100,
                        width: 200,
                        color: Colors.red,
                        child: Text('channel name is empty'),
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
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Align(
            //   alignment: Alignment.topRight,
            //   child: StreamBuilder<int?>(
            //       stream: context.read<CallIdolCubit>().callRepo.userLocalUid,
            //       builder: (context, snapshot) {
            //         print('---current view id: ${snapshot.data}  ');
            //         return Row(
            //           mainAxisAlignment: MainAxisAlignment.end,
            //           children: [
            //             Padding(
            //               padding: const EdgeInsets.only(top: 24, right: 24),
            //               child: SizedBox(
            //                 width: 240,
            //                 height: 150,
            //                 child: Center(
            //                     child: ClipRRect(
            //                         borderRadius: BorderRadius.circular(24),
            //                         child: Image.asset(AssetPath().idolV1)
            //                         // AgoraVideoView(
            //                         //   controller: VideoViewController(
            //                         //     rtcEngine:
            //                         //         context.read<CallIdolCubit>().callRepo.engine,
            //                         //     // canvas: VideoCanvas(uid: 0),
            //                         //     canvas: const VideoCanvas(uid: 0),
            //                         //   ),
            //                         // ), // your widget
            //                         )),
            //               ),
            //             ),
            //           ],
            //         );
            //       }),
            // ),
            BlocBuilder<CallIdolCubit, CallIdolState>(
              buildWhen: (previous, current) =>
                  previous.showMotion != current.showMotion ||
                  previous.channelName != current.channelName,
              builder: (context, state) {
                return state.showMotion
                    ? BlocProvider(
                        lazy: false,
                        create: (context) => ListenIdolAndMotionCubit(
                            callRepo: context.read<CallIdolCubit>().callRepo,
                            roomId: state.channelName),
                        child: Center(
                            child: SizedBox(
                                width: 971.width,
                                child: const ListenIdolAndMotion())),
                      )
                    : const SizedBox.shrink();
              },
            )
          ],
        ),
        Center(
          child: BlocBuilder<CallIdolCubit, CallIdolState>(
            buildWhen: (previous, current) =>
                previous.adminInCall != current.adminInCall,
            builder: (context, state) {
              return state.adminInCall
                  ? Text(StringContent.adminInCall.text)
                  : const SizedBox();
            },
          ),
        )
      ],
    );
  }

  Widget _remoteVideoIdol({
    required int remoteUid,
    required List<int> listUidJoin,
    required RtcEngine engine,
    required String channel,
    required VoidCallback touch,
  }) {
    if (remoteUid != 0 && listUidJoin.contains(remoteUid)) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(24.height),
        child: AgoraVideoView(
          controller: VideoViewController.remote(
            rtcEngine: engine,
            canvas: VideoCanvas(uid: remoteUid),
            connection: RtcConnection(channelId: channel),
          ),
        ),
      );
    } else {
      return const CircularProgressIndicator();
    }
  }
}
