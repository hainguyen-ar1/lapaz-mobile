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
      height: 72.0.toSizeHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.neutral100))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 72.0.toSizeHeight,
            width: 76.0.toSizeWidth,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: MyColor.neutral100,
                ),
              ),
            ),
            child: Image.asset(
              AssetPath().logoLapaz,
              height: 24,
              width: 39,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, top: 16, bottom: 16),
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
            padding: const EdgeInsets.only(top: 16, bottom: 16, right: 24),
            child: Container(
                height: 40.0.toSizeHeight,
                width: 60.0.toSizeWidth,
                child: Image.asset(
                  AssetPath().avatarCall,
                )),
          ),
        ],
      ),
    );
  }
}
