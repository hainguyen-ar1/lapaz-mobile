import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class WaitingIdol extends StatelessWidget {
  final CallStatus callStatus;
  const WaitingIdol({super.key, required this.callStatus});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AssetPath().bgrSplash), fit: BoxFit.cover)),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 192,
              width: 192,
              child: Image.asset(AssetPath().avatarCall),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              callStatus == CallStatus.end
                  ? StringContent.callEnd.text
                  : StringContent.calling.text,
              style: MyTextStyle.weight500With(size: 18, lineHeight: 24 / 18)
                  .copyWith(color: Colors.white),
            ),
            const SizedBox(
              height: 24,
            ),
            callStatus == CallStatus.end
                ? const SizedBox()
                : Text(
                    StringContent.happyWaiting.text,
                    style:
                        MyTextStyle.weight400With(size: 16, lineHeight: 20 / 16)
                            .copyWith(color: MyColor.neutral300),
                  ),
            const SizedBox(
              height: 32,
            ),
            callStatus == CallStatus.end
                ? SimpleButton(
                    // onTap: ,
                    onTap: () {
                      context
                          .read<NavbarCubit>()
                          .changePageView(type: PageViewType.home);
                      context.read<CustomerCallCubit>().backHome();
                      context.read<NavbarCubit>().resetShowNavBar();
                    },
                    type: TypeSimpButton.orange,
                    content: StringContent.endCall.text,
                    width: 148,
                    height: 52,
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }
}
