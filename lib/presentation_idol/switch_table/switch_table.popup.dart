import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/presentation_idol/switch_table/switch_table_cubit/switch_table_cubit.dart';
import 'package:lapaz/presentation_idol/switch_table/widget/header_zone.dart';
import 'package:lapaz/presentation_idol/switch_table/widget/table_item.dart';

class SwitchTable extends StatelessWidget {
  const SwitchTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          height: 720.0.toSizeHeight,
          width: 800.0.toSizeWidth,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
          ),
          child: Stack(
            children: [
              Row(
                children: [
                  const Spacer(),
                  WrapDisableMultiClick(
                    onTap: () {
                      context.pop();
                    },
                    child: const Padding(
                      padding: EdgeInsets.only(top: 16, right: 16),
                      child: Icon(
                        Icons.close,
                        color: MyColor.neutral400,
                        size: 32,
                      ),
                    ),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(32),
                child: Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          StringContent.listDevice.text,
                          style: MyTextStyle.weight500With(
                                  size: 24, lineHeight: 29)
                              .copyWith(color: MyColor.neutral900),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      BlocBuilder<SwitchTableCubit, SwitchTableState>(
                        buildWhen: (previous, current) => previous != current,
                        builder: (context, state) {
                          return Container(
                            height: 44,
                            width: double.infinity,
                            color: Colors.white,
                            child: Expanded(
                                child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      return WrapDisableMultiClick(
                                        onTap: () {
                                          context
                                              .read<SwitchTableCubit>()
                                              .changeZoneSelectedIndex(
                                                  index: index,
                                                  zoneId: state.zones
                                                          .data?[index].id ??
                                                      0);
                                        },
                                        child: HeaderZone(
                                          isSelected:
                                              index == state.zoneSelectedIndex,
                                          zoneName:
                                              state.zones.data?[index].name ??
                                                  '',
                                        ),
                                      );
                                    },
                                    itemCount: state.zones.data?.length)),
                          );
                        },
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      SizedBox(
                        width: 736.0.toSizeWidth,
                        // height: 497.0.toSizeHeight,
                        height: 543.0.toSizeHeight,
                        child: BlocBuilder<SwitchTableCubit, SwitchTableState>(
                          buildWhen: (previous, current) =>
                              previous != current &&
                              previous.tablets.data != current.tablets.data,
                          builder: (context, state) {
                            return GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisSpacing: 45,
                                      mainAxisSpacing: 45,
                                      crossAxisCount: 4),
                              itemCount: state.tablets.data?.length,
                              itemBuilder: (context, index) {
                                return WrapDisableMultiClick(
                                  onTap: () {
                                    // context.pop();
                                    print('join call');
                                  },
                                  child: StreamBuilder<UserFirebase>(
                                      stream: context
                                          .read<IdolRepo>()
                                          .listenUserFirebase(
                                              userId:
                                                  '${state.tablets.data?[index].id}'),
                                      builder: (context, snapshot) {
                                        print(
                                            '---new status: ${snapshot.data?.status}');
                                        return TableItem(
                                          status: snapshot.data?.status ??
                                              StatusUserFirebase.none,
                                          // status: state.tablets.data?[index]
                                          //         .status ??
                                          //     StatusUserFirebase.surving,
                                          tableId:
                                              state.tablets.data?[index].id ??
                                                  0,
                                          tableName: state.tablets.data?[index]
                                                  .numberOfZone ??
                                              'Table ${index + 1} Zone A',
                                        );
                                      }),
                                );
                              },
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
