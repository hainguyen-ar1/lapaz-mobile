import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/main.dart';
import 'package:lapaz/presentation/call_page/call_view.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/call_page/idol_call_view/idol_view.dart';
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
          previous != current && previous.callEnd != current.callEnd,
      builder: (context, state) {
        return Scaffold(
          key: callPageKey,
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              CallView(
                inCalling: !state.callEnd,
              ),
              state.callEnd
                  ? const SizedBox()
                  : BlocBuilder<NavbarCubit, NavbarState>(
                      buildWhen: (previous, current) =>
                          previous != current &&
                          previous.showNavBar != current.showNavBar,
                      builder: (context, state) {
                        return state.showNavBar
                            ? Padding(
                                padding:
                                    const EdgeInsets.only(top: 24, left: 24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 283,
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
                                                    AssetPath().icCamera)
                                                : SvgPicture.asset(AssetPath()
                                                    .icCameraDisable);
                                          },
                                        )),
                                    const SizedBox(
                                      height: 16,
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
                                                    AssetPath().icMic)
                                                : SvgPicture.asset(
                                                    AssetPath().icMicDisable);
                                          },
                                        )),
                                    const SizedBox(
                                      height: 16,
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
                                          AssetPath().icEndCall),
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
