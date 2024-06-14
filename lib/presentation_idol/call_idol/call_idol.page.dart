import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/idol_call_view.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/bottom_call_page_idol.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/header_idol_call.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/left_menu_idol_call.dart';
import 'package:lapaz/presentation_idol/chat/chat_idol_call_page.dart';

class IdolCallPage extends StatelessWidget {
  final bool inCalling = true;
  final IdolCallExtra extra;
  const IdolCallPage({
    super.key,
    required this.extra,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CallIdolCubit, CallIdolState>(
        buildWhen: (previous, current) =>
            previous != current && previous.callStatus != current.callStatus,
        builder: (context, state) {
          return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                const HeaderIdolCall(),
                Row(
                  children: [
                    const LeftMenuIdolCall(),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 40,
                              child: Row(
                                children: [
                                  Text(
                                    extra.tabletName,
                                    style: MyTextStyle.weight500With(
                                            size: 24.0.toSizeHeight,
                                            lineHeight: 29.0.toSizeHeight)
                                        .copyWith(color: Colors.black),
                                  ),
                                  SizedBox(
                                    width: 24.0.toSizeWidth,
                                  ),
                                  Container(
                                    height: 40.0.toSizeHeight,
                                    width: 88.0.toSizeWidth,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: MyColor.primary500,
                                        width: 2,
                                      ),
                                    ),
                                    child: Text(
                                      StringContent.switchTable.text,
                                      style: MyTextStyle.weight700With(
                                              size: 14.0.toSizeHeight,
                                              lineHeight: 20.0.toSizeHeight)
                                          .copyWith(color: MyColor.primary500),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 24.0.toSizeHeight,
                            ),
                            SizedBox(
                              height: 808.0.toSizeHeight,
                              width: 1396.0.toSizeWidth,
                              child: IdolCallView(inCalling: inCalling),
                            ),
                            SizedBox(
                              height: 24.0.toSizeHeight,
                            ),
                            // Spacer(),
                            // Expanded(
                            //     child: Container(
                            //   child: Text('data'),
                            // )),
                            const BottomCallPageIdol()
                          ],
                        ),
                      ),
                    ),
                    ChatInIdolCallPage(
                      currentUserId:
                          context.read<UserRepository>().getUser()?.id ?? 0,
                    )
                  ],
                )
              ],
            ),
          );

          // return IdolCallView(inCalling: !state.callEnd);
          // return Container(
          //   child: Text('ido call page'),
          // );
        },
      ),
    );
  }
}
