import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/cubit/listen.background.image.cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:lapaz/presentation/splash/splash.bloc.dart';

class WaitingIdol extends StatelessWidget {
  final CallStatus callStatus;
  final bool hadPartnerInRoom;
  final bool wasOnTheCall;
  const WaitingIdol(
      {super.key,
      required this.callStatus,
      required this.hadPartnerInRoom,
      required this.wasOnTheCall});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      // decoration: BoxDecoration(
      //     image: DecorationImage(
      //         image: AssetImage(AssetPath().bgrSplash), fit: BoxFit.cover)),

      child: Stack(
        children: [
          Positioned.fill(
              child: BlocBuilder<ListenBlackgroundImageCubit, String?>(
            builder: (context, state) => state != null && state != ""
                ? CachedNetworkImage(
                    imageUrl: state,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Image.asset(
                      AssetPath().bgrSplash,
                      fit: BoxFit.cover,
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      AssetPath().bgrSplash,
                      fit: BoxFit.cover,
                    ),
                  )
                : Image.asset(
                    AssetPath().bgrSplash,
                    fit: BoxFit.cover,
                  ),
          )),
          Positioned.fill(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 192.height,
                    width: 192.height,
                    child: Image.asset(AssetPath().avatarCall),
                  ),
                  SizedBox(
                    height: 16.height,
                  ),
                  Text(
                    // (callStatus == CallStatus.end || hadPartnerInRoom)
                    wasOnTheCall
                        ? StringContent.callEnd.text
                        : StringContent.calling.text,
                    style: MyTextStyle.weight500With(
                            size: 18.height, lineHeight: 24.height)
                        .copyWith(color: Colors.white),
                  ),
                  SizedBox(
                    height: 24.height,
                  ),
                  // (callStatus == CallStatus.end || hadPartnerInRoom)
                  wasOnTheCall
                      ? const SizedBox()
                      : BlocBuilder<NavbarCubit, NavbarState>(
                          buildWhen: (previous, current) =>
                              previous.callFromIdol != current.callFromIdol,
                          builder: (context, state) {
                            return Text(
                              state.callFromIdol
                                  ? StringContent.waitingIdolJoin.text
                                  : StringContent.happyWaiting.text,
                              style: MyTextStyle.weight400With(
                                      size: 16.height, lineHeight: 20.height)
                                  .copyWith(color: MyColor.neutral300),
                            );
                          },
                        ),
                  SizedBox(
                    height: 32.height,
                  ),
                  // (callStatus == CallStatus.end || hadPartnerInRoom)
                  wasOnTheCall
                      ? SimpleButton(
                          // onTap: ,
                          onTap: () {
                            context
                                .read<NavbarCubit>()
                                .changePageView(type: PageViewType.home);
                            context.read<CustomerCallCubit>().backHome();
                            context.read<NavbarCubit>().resetShowNavBar();
                            context
                                .read<SplashBloc>()
                                .getAllData(onDone: () {});
                          },
                          type: TypeSimpButton.orange,
                          content: StringContent.endCall.text,
                          width: 148.width,
                          height: 52.height,
                        )
                      : const SizedBox()
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
