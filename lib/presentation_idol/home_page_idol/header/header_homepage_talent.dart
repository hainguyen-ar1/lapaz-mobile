import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';

class HeaderHomePageTalent extends StatelessWidget {
  const HeaderHomePageTalent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.neutral100))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: MyColor.neutral100,
                ),
              ),
            ),
            child: Image.asset(
              AssetPath().logoLapaz,
              // height: 24.height,
              // width: 39.width,
            ),
          ),
          Expanded(
            child: Row(
              children: [
                TextButton(
                    onPressed: () {
                      context.read<AuthenticationRepository>().logOut();
                    },
                    child: Text("Logout"))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 16, right: 24),
            child: SizedBox(
                height: 40,
                width: 60,
                child: Image.asset(
                  AssetPath().avatarCall,
                )),
          ),
        ],
      ),
    );
  }
}
