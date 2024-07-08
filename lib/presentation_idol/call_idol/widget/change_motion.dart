import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';

class ChangeMotionWidget extends StatelessWidget {
  final List<DataListMotion> listMotion;
  const ChangeMotionWidget({super.key, required this.listMotion});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240.width,
      child: Wrap(
        spacing: 8.width,
        runSpacing: 8.height,
        children: List.generate(listMotion.length,
            (index) => ItemMotion(motion: listMotion[index])).toList(),
      ),
    );
  }
}

class ItemMotion extends StatelessWidget {
  final DataListMotion motion;
  const ItemMotion({super.key, required this.motion});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: () {
        context.read<CallIdolCubit>().changeMotion(motion: motion);
      },
      child: Container(
        height: 34.height,
        decoration: BoxDecoration(
          color: 
          // Colors.blue,
          motion.id == context.read<CallIdolCubit>().state.motionSelected.id
              ? MyColor.primary300
              : MyColor.neutral100,
          borderRadius: BorderRadius.all(Radius.circular(8.height)),
        ),
        child: Padding(
          padding:
              EdgeInsets.only(top: 8.height, left: 3.width, right: 3.width),
          child: Text(
            motion.nameView ?? '',
            style: MyTextStyle.weight500With(
                    size: 12.height, lineHeight: 18.height)
                .copyWith(color: MyColor.neutral900),
          ),
        ),
      ),
    );
  }
}
