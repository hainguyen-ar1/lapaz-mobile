import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/share_widget/simp_button_icon.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';

import 'widget.show.chat.cubit.dart';

class WidgetShowChat extends StatelessWidget {
  const WidgetShowChat({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WidgetShowChatCubit, WidgetShowChatState>(
      builder: (context, state) {
        return SizedBox(
          width: 147.width,
          height: 52.height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: SimpleButtonIcon(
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
              ),
              Positioned(
                top: -12.height,
                right: 10.width,
                child: state.hasMessRoomVtuber || state.hasMessRoomOperation
                    ? Container(
                        width: 26.height,
                        height: 26.height,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13.height),
                          color: MyColor.error500,
                          border: Border.all(
                            width: 2.height,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              )
            ],
          ),
        );
      },
    );
  }
}
