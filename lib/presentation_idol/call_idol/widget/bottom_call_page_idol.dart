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
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/share_widget/simp_button_icon.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';

class BottomCallPageIdol extends StatelessWidget {
  const BottomCallPageIdol({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        children: [
          BlocBuilder<CallIdolCubit, CallIdolState>(
            buildWhen: (previous, current) =>
                previous != current && previous.micOn != current.micOn,
            builder: (context, state) {
              return WrapDisableMultiClick(
                onTap: () {
                  context.read<CallIdolCubit>().changeMic();
                },
                child: SvgPicture.asset(
                  state.micOn ? AssetPath().icMic : AssetPath().icMicDisable,
                ),
              );
            },
          ),
          const SizedBox(
            width: 16,
          ),
          SvgPicture.asset(
            AssetPath().icEmotion,
          ),
          const SizedBox(
            width: 16,
          ),
          SvgPicture.asset(
            AssetPath().icChangeBgrIdol,
          ),
          const SizedBox(
            width: 16,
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
          const SizedBox(
            width: 16,
          ),
          const Spacer(),
          SimpleButtonIcon(
            type: TypeSimpButton.orange,
            content: StringContent.order.text,
            width: 120.0.toSizeWidth,
            icon: SvgPicture.asset(
              AssetPath().icOrder,
            ),
            paddingIconText: 8.0.toSizeWidth,
            paddingHorizontal: 24.0.toSizeWidth,
            height: 52.0.toSizeHeight,
            onTap: () {
              print('---to order');
            },
          ),
          SizedBox(
            width: 16.0.toSizeWidth,
          ),
          SimpleButtonIcon(
            type: TypeSimpButton.orange2,
            content: '業務連絡',
            width: 147.0.toSizeWidth,
            icon: SvgPicture.asset(
              AssetPath().icMess,
            ),
            paddingIconText: 8.0.toSizeWidth,
            paddingHorizontal: 24.0.toSizeWidth,
            height: 52.0.toSizeHeight,
            onTap: () {
              print('---to chat');
            },
          ),
        ],
      ),
    );
  }
}
