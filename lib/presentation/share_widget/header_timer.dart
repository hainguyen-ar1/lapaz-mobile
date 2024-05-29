import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/enum/page_view.enum.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/clock_header.dart';

class HeaderAppbar extends StatelessWidget {
  const HeaderAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    var date = DateTime.now();
    var dateShow =
        '${DateFormat('yyyy/MM/dd').format(date)} (${DateFormat('EEEE').format(date).getDayOfWeek()}), ';

    return Container(
      height: 60,
      width: double.infinity,
      color: const Color(0xFF99540D),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 6, bottom: 6),
            child: SvgPicture.asset(AssetPath().logo),
          ),
          const SizedBox(
            width: 16,
          ),
          SvgPicture.asset(AssetPath().lineMeo),
          const Spacer(),
          BlocBuilder<NavbarCubit, NavbarState>(
            buildWhen: (previous, current) =>
                previous != current &&
                previous.currentPageView != current.currentPageView,
            builder: (context, state) {
              return state.currentPageView == TypePageView.private.index
                  ? Text(
                      StringContent.privateHeader.text,
                      style: MyTextStyle.weight500With(
                              size: 20, lineHeight: 24 / 20)
                          .copyWith(color: Colors.white),
                    )
                  : Row(
                      children: [
                        Text(
                          dateShow,
                          style: MyTextStyle.weight500With(
                                  size: 20, lineHeight: 24 / 20)
                              .copyWith(color: Colors.white),
                        ),
                        const ClockHeader(),
                      ],
                    );
            },
          ),
          const SizedBox(
            width: 24,
          )
        ],
      ),
    );
  }
}

class DateTimeHeader extends StatelessWidget {
  const DateTimeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
