import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/share_widget/simp_button_icon.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/upload_profile_idol/upload.profile.idol.page.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomCallPageIdol extends StatelessWidget {
  final String tabletId;
  const BottomCallPageIdol({super.key, required this.tabletId});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64.height,
      child: Row(
        children: [
          BlocBuilder<CallIdolCubit, CallIdolState>(
            buildWhen: (previous, current) =>
                previous != current && previous.micOn != current.micOn ||
                previous.adminIdFirebase != current.adminIdFirebase ||
                previous.listUserInRoom != current.listUserInRoom ||
                previous.listChange != current.listChange,
            builder: (context, state) {
              return WrapDisableMultiClick(
                onTap: () {
                  if (!state.listUserInRoom
                      .contains(int.tryParse(state.adminIdFirebase))) {
                    context.read<CallIdolCubit>().changeMic();
                  }
                },
                child: SvgPicture.asset(
                  state.micOn ? AssetPath().icMic : AssetPath().icMicDisable,
                ),
              );
            },
          ),
          SizedBox(
            width: 16.width,
          ),
          BlocBuilder<CallIdolCubit, CallIdolState>(
            buildWhen: (previous, current) =>
                previous.showMotion != current.showMotion,
            builder: (context, state) {
              return WrapDisableMultiClick(
                onTap: () {
                  context.read<CallIdolCubit>().showEmotion();
                },
                child: SvgPicture.asset(
                  AssetPath().icEmotion,
                  color: state.showMotion
                      ? MyColor.primary300
                      : Colors.transparent,
                ),
              );
            },
          ),
          SizedBox(
            width: 16.width,
          ),
          BlocBuilder<CallIdolCubit, CallIdolState>(
            builder: (context, state) {
              return WrapDisableMultiClick(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) =>
                        UploadProfileIdolPage(roomId: state.channelName),
                  );
                },
                child: SvgPicture.asset(
                  AssetPath().icChangeBgrIdol,
                ),
              );
            },
          ),
          SizedBox(
            width: 16.width,
          ),
          GestureDetector(
            onTap: () {
              context.showLoadingDialog(callback: (loading) {
                context.read<CallIdolCubit>().endCall(onError: (err) {
                  loading.pop();
                  context.read<ErrorCubit>().showDialog(messageErr: err);
                }, onSuccess: () {
                  loading.pop();
                  print('---encall from idol success');
                  // GoRouter.of(context).pop();
                });
              });
            },
            child: SvgPicture.asset(
              AssetPath().icEndCall,
            ),
          ),
          SizedBox(
            width: 16.width,
          ),
          const Spacer(),
          SimpleButtonIcon(
            type: TypeSimpButton.orange,
            content: StringContent.order.text,
            width: 120.width,
            icon: SvgPicture.asset(
              AssetPath().icOrder,
              width: 24.width,
              height: 24.height,
            ),
            paddingIconText: 8.width,
            paddingHorizontal: 24.width,
            height: 52.height,
            onTap: () async {
              // await launchUrl(Uri.parse(
              // 'https://www.youtube.com/watch?v=z34FYFimc3Y&ab_channel=CapCutChill'));
              await launchUrl(Uri.parse('/talent/users/$tabletId/orders'));
            },
          ),
          SizedBox(
            width: 16.width,
          ),
          SimpleButtonIcon(
            type: TypeSimpButton.orange2,
            content: StringContent.connectAdmin.text,
            width: 147.width,
            icon: SvgPicture.asset(
              AssetPath().icMess,
              width: 24.width,
              height: 24.height,
            ),
            paddingIconText: 8.width,
            paddingHorizontal: 24.width,
            height: 52.height,
            onTap: () {
              print('---to chat');
              context.read<ManagerIdolCubit>().changeShowChat();
            },
          ),
        ],
      ),
    );
  }
}
