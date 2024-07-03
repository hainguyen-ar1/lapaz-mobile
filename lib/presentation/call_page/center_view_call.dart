import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/main.dart';
import 'package:lapaz/presentation/call_page/call_view.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';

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
          key: callPageKey,
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              BlocProvider(
                create: (context) => IdolCallViewCubit(),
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
                    )
            ],
          ),
        );
      },
    );
  }
}
