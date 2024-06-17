import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';

class RemoteVideoCallAdmin extends StatelessWidget {
  const RemoteVideoCallAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: StreamBuilder<int?>(
          stream: context.read<CallAdminCubit>().callRepo.viewPartner,
          builder: (context, snapshot) {
            print('----partner join: ${snapshot.data}');
            return GestureDetector(
              onTap: () {
                print('----tap callll');
              },
              child: BlocBuilder<CallAdminCubit, CallAdminState>(
                buildWhen: (previous, current) =>
                    previous != current &&
                    previous.channelName != current.channelName,
                builder: (context, state) {
                  print(
                      '----build remote video ${state.channelName} ${snapshot.data}');
                  return state.channelName.isNotEmpty
                      ? _remoteVideoAdmin(
                          engine:
                              context.read<CallAdminCubit>().callRepo.engine,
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
    );
  }
}

Widget _remoteVideoAdmin({
  required int remoteUid,
  required RtcEngine engine,
  required String channel,
  required VoidCallback touch,
}) {
  if (remoteUid != 0) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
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
