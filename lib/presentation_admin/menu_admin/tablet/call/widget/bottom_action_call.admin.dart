import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button_icon.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomActionCallAdmin extends StatelessWidget {
  final String tabletId;
  const BottomActionCallAdmin({super.key, required this.tabletId});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        children: [
          BlocBuilder<CallAdminCubit, CallAdminState>(
            builder: (context, state) {
              return state.callStatus == CallStatus.connected
                  ? WrapDisableMultiClick(
                      onTap: () {
                        context.read<CallAdminCubit>().changeMic();
                      },
                      child: BlocBuilder<CallAdminCubit, CallAdminState>(
                        buildWhen: (previous, current) =>
                            previous.micOn != current.micOn,
                        builder: (context, state) {
                          return SvgPicture.asset(
                            state.micOn
                                ? AssetPath().icMic
                                : AssetPath().icMicDisable,
                          );
                        },
                      ),
                    )
                  : const SizedBox.shrink();
            },
          ),
          const SizedBox(
            width: 16,
          ),
          BlocBuilder<CallAdminCubit, CallAdminState>(
            buildWhen: (previous, current) =>
                previous.showMotion != current.showMotion,
            builder: (context, state) {
              return WrapDisableMultiClick(
                onTap: () {
                  context.read<CallAdminCubit>().showEmotion();
                },
                child: state.showMotion
                    ? SvgPicture.asset(
                        AssetPath().icEmotion,
                        color: MyColor.primary300,
                      )
                    : SvgPicture.asset(
                        AssetPath().icEmotion,
                      ),
              );
            },
          ),
          const SizedBox(
            width: 16,
          ),
          WrapDisableMultiClick(
            onTap: () {
              context.read<CallAdminCubit>().endCall(onSuccess: (onSuccess) {
                context.read<TabletAdminCubit>().showListTablet();
              }, onError: (onError) {
                context.showErrorDialog(title: 'error', content: onError);
              });
            },
            child: SvgPicture.asset(
              AssetPath().icEndCall,
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          const Spacer(),
          SimpleButtonIcon(
            type: TypeSimpButton.orange,
            content: StringContent.order.text,
            width: 120.width,
            icon: SvgPicture.asset(
              AssetPath().icOrder,
            ),
            paddingIconText: 8.width,
            paddingHorizontal: 24.width,
            height: 52.width,
            onTap: () async {
              print('---to order');
              await launchUrl(Uri.parse('/admin/users/$tabletId/orders'));
            },
          ),
        ],
      ),
    );
  }
}
