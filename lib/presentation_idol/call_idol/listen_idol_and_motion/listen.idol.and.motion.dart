import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/presentation_idol/call_idol/listen_idol_and_motion/color_motion.enum.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/change_motion.dart';

import 'listen.idol.and.motion.cubit.dart';

class ListenIdolAndMotion extends StatelessWidget {
  const ListenIdolAndMotion({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListenIdolAndMotionCubit, ListenIdolAndMotionCubitState>(
      builder: (context, state) {
        return Wrap(
          spacing: 30.width,
          runSpacing: 30.height,
          children: List.generate(
              state.listMotion.length,
              (index) => WrapDisableMultiClick(
                    onTap: () {
                      context
                          .read<ListenIdolAndMotionCubit>()
                          .changeMotion(motion: state.listMotion[index]);
                    },
                    child: ItemMotion(
                      motion: state.listMotion[index],
                      select: DataListMotion(id: state.motionIdSelected),
                      isAdmin: false,
                      colorMotion: ColorMotion.values
                          .firstWhere((element) => element.index == index)
                          .color,
                    ),
                  )).toList(),
        );
      },
    );
  }
}
