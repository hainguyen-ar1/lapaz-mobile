import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/change_motion.dart';

class RemoteVideoCallAdmin extends StatelessWidget {
  const RemoteVideoCallAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Center(
        child: GestureDetector(
          onTap: () {
            print('----tap callll');
          },
          child: BlocBuilder<CallAdminCubit, CallAdminState>(
            buildWhen: (previous, current) =>
                previous != current &&
                    previous.channelName != current.channelName ||
                previous.listUserInRoom != current.listUserInRoom ||
                previous.tabletIdFirebase != current.tabletIdFirebase,
            builder: (context, state) {
              var remoteIdFirebase = int.tryParse(state.tabletIdFirebase) ?? 0;
              print(
                  '----build remote video ${state.channelName}  idFirebase:$remoteIdFirebase');
              return state.channelName.isNotEmpty
                  ? _remoteVideoAdmin(
                      engine: context.read<CallAdminCubit>().callRepo.engine,
                      channel: state.channelName,
                      remoteUid: remoteIdFirebase,
                      touch: () {
                        // context.read<NavbarCubit>().touchShowNavBar();
                      },
                      listRemoteUid: state.listUserInRoom,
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
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 24, right: 24),
                child: SizedBox(
                  width: 160,
                  height: 90,
                  child: Center(
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(AssetPath().idolV1)
                          // AgoraVideoView(
                          //   controller: VideoViewController(
                          //     rtcEngine:
                          //         context.read<CallIdolCubit>().callRepo.engine,
                          //     // canvas: VideoCanvas(uid: 0),
                          //     canvas: const VideoCanvas(uid: 0),
                          //   ),
                          // ), // your widget
                          )),
                ),
              ),
            ],
          ),
          BlocBuilder<CallAdminCubit, CallAdminState>(
            buildWhen: (previous, current) =>
                previous.listMotion != current.listMotion ||
                previous.motionSelected != current.motionSelected ||
                previous.showMotion != current.showMotion,
            builder: (context, state) {
              var select = context.read<CallAdminCubit>().state.motionSelected;
              return (state.showMotion == true)
                  ? SizedBox(
                      width: 240.width,
                      child: Wrap(
                        spacing: 8.width,
                        runSpacing: 8.height,
                        children: List.generate(
                            state.listMotion.length,
                            (index) => WrapDisableMultiClick(
                                  onTap: () {
                                    context.read<CallAdminCubit>().changeMotion(
                                        motion: state.listMotion[index]);
                                  },
                                  child: ItemMotion(
                                    motion: state.listMotion[index],
                                    select: select,
                                  ),
                                )).toList(),
                      ),
                    )
                  : const SizedBox();
            },
          )
        ],
      ),
    ]);
  }
}

Widget _remoteVideoAdmin({
  required int remoteUid,
  required List<int> listRemoteUid,
  required RtcEngine engine,
  required String channel,
  required VoidCallback touch,
}) {
  print('----remote video admin $remoteUid $channel');
  if (remoteUid != 0 && listRemoteUid.contains(remoteUid)) {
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
