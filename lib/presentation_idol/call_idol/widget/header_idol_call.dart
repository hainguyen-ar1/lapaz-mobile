import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/presentation_idol/call_idol/listen_all_tablet/listen.all.tablet.cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/tag_table_available.dart';
class HeaderIdolCall extends StatelessWidget {
  final IdolCallExtra extra;
  const HeaderIdolCall({super.key, required this.extra});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.height,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.neutral100))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 24.width),
          TagTableAvailable(name: extra.tabletName, isJoinRoom: true),
          Expanded(
            child: BlocBuilder<ListenAllTabletCubit, ListenAllTabletCubitState>(
              builder: (context, state) {
                return Padding(
                    padding: EdgeInsets.only(
                        left: 8.width, top: 16.height, bottom: 16.height),
                    child: ListView.builder(
                      itemCount: state.listTablet.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: ((context, index) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: StreamBuilder<UserFirebase>(
                                stream: context
                                    .read<ListenAllTabletCubit>()
                                    .idolRepo
                                    .listenUserFirebase(
                                        userId:
                                            '${state.listTablet[index].id}'),
                                builder: (context, snapshot) {
                                  return snapshot.data?.status ==
                                          StatusUserFirebase.waiting
                                      ? TagTableAvailable(
                                          name:
                                              "${state.listTablet[index].seat?.name ?? ""}-${state.listTablet[index].zone?.name ?? ""}",
                                          isJoinRoom: false,
                                        )
                                      : const SizedBox.shrink();
                                }),
                          )),
                    ));
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                top: 16.height, bottom: 16.height, right: 24.width),
            child: SizedBox(
                height: 40.height,
                width: 60.width,
                child: Image.asset(
                  AssetPath().avatarCall,
                )),
          ),
        ],
      ),
    );
  }
}
