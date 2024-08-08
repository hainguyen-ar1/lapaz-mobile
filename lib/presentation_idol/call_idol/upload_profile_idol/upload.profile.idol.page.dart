import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

import 'upload_avatar/upload.avatar.cubit.dart';
import 'upload_avatar/upload.avatar.view.dart';
import 'upload_background/upload.background.cubit.dart';
import 'upload_background/upload.background.view.dart';

enum TapSelectUpload {
  avatar("アバター設定"),
  background("背景設定");

  final String name;
  const TapSelectUpload(this.name);
}

class UploadProfileIdolPage extends StatefulWidget {
  final String roomId;
  const UploadProfileIdolPage({super.key, required this.roomId});

  @override
  State<UploadProfileIdolPage> createState() => _UploadProfileIdolPageState();
}

class _UploadProfileIdolPageState extends State<UploadProfileIdolPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        textStyle: const TextStyle(fontFamily: 'NotoSansJP'),
        color: Colors.transparent,
        child: Container(
          height: 720,
          width: 800,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -16,
                right: -16,
                child: WrapDisableMultiClick(
                  onTap: () {
                    context.pop();
                  },
                  child: const Icon(
                    Icons.close,
                    color: MyColor.neutral400,
                    size: 32,
                  ),
                ),
              ),
              Positioned.fill(
                  child: Column(
                children: [
                  Text(
                    StringContent.avatarBackground.text,
                    style: MyTextStyle.weight500With(size: 24, lineHeight: 29)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    height: 44,
                    child: TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: MyColor.primary500,
                      labelStyle: MyTextStyle.weight500With(
                          size: 14.height, lineHeight: 18.height),
                      unselectedLabelStyle: MyTextStyle.weight500With(
                          size: 14.height, lineHeight: 18.height),
                      labelPadding: EdgeInsets.zero,
                      indicatorColor: MyColor.primary500,
                      indicatorWeight: 2,
                      unselectedLabelColor: MyColor.neutral300,
                      tabs: [
                        Tab(text: StringContent.avatarTitle.text),
                        Tab(text: StringContent.backgroundTitle.text),
                      ],
                      controller: _tabController,
                      onTap: (index) {},
                    ),
                  ),
                  Expanded(
                      child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                        BlocProvider(
                          lazy: false,
                          create: (context) =>
                              UploadAvatarCubit(roomId: widget.roomId),
                          child: const UploadAvatarView(),
                        ),
                        BlocProvider(
                          create: (context) => UploadBackgroundCubit(roomId: widget.roomId),
                          child: const UploadBackgroundView(),
                        ),
                      ]))
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
