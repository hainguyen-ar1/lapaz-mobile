import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/tag_table_available.dart';

class HeaderIdolCall extends StatelessWidget {
  const HeaderIdolCall({super.key});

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
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                  left: 24.width, top: 16.height, bottom: 16.height),
              child: ListView.builder(
                itemCount: 20,
                scrollDirection: Axis.horizontal,
                itemBuilder: ((context, index) => const Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: TagTableAvailable(),
                    )),
              ),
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
