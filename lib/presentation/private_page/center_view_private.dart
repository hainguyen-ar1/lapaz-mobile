import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/big_clock.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class CenterViewPrivate extends StatelessWidget {
  const CenterViewPrivate({super.key});

  @override
  Widget build(BuildContext context) {
    var date = DateTime.now();
    var dateShow =
        '${DateFormat('yyyy/MM/dd').format(date)} (${DateFormat('EEEE').format(date).getDayOfWeek()}), ';
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const BigClock(),
          const SizedBox(
            height: 83,
          ),
          Text(
            dateShow,
            style: MyTextStyle.weight700With(size: 28, lineHeight: 34 / 28)
                .copyWith(color: Colors.white),
          ),
          const SizedBox(
            height: 34,
          ),
          SimpleButton(
              onTap: () => context
                  .read<NavbarCubit>()
                  .changePageView(type: PageViewType.call),
              type: TypeSimpButton.orange,
              content: StringContent.callIdol.text,
              width: 228,
              height: 72),
        ],
      ),
    );
  }
}
