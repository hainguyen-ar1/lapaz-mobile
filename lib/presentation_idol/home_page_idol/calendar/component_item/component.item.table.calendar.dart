import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type.calendar.idol.dart';
import 'package:lapaz/data/model/idol/calendar.idol.model.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_idol/switch_table/switch_table.popup.dart';
import 'package:lapaz/presentation_idol/switch_table/switch_table_cubit/switch_table_cubit.dart';
import 'component.item.table.calendar.cubit.dart';
import 'component.item.table.calendar.cubit.state.dart';

double ratio = (163 - 18) / 60;

class ComponentItemCalendar extends StatelessWidget {
  const ComponentItemCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;
        return Container(
          padding: const EdgeInsets.all(8),
          child: BlocBuilder<ComponentItemCalendarCubit,
              ComponentItemCalendarCubitState>(
            builder: (context, state) {
              return state.status == StatusItem.success
                  ? Stack(
                      children: state.listData
                          .map((element) => Positioned(
                              top: element.minutebooking * ratio,
                              child: ViewItem(
                                element: element,
                                width: width,
                              )))
                          .toList(),
                    )
                  : const SizedBox.shrink();
            },
          ),
        );
      },
    );
  }
}

class ViewItem extends StatelessWidget {
  final CalendarIdolModel element;
  final double width;
  const ViewItem({super.key, required this.element, required this.width});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: element.status == TypeCalendarIdol.started
          ? () {
              // var switchTableCubitOutside = context.read<SwitchTableCubit>();
              var idolRepoOutside = context.read<IdolRepo>();
              showDialog(
                  context: context,
                  builder: (context) => RepositoryProvider(
                        create: (context) => idolRepoOutside,
                        child: BlocProvider(
                          lazy: false,
                          create: (context) => SwitchTableCubit(
                              idolRepo: idolRepoOutside,
                              userRepository: context.read<UserRepository>()),
                          child: const SwitchTable(),
                        ),
                      ));
            }
          : null,
      child: Container(
        height: element.timeBooking * ratio,
        padding: const EdgeInsets.all(8),
        width: width - 16,
        decoration: BoxDecoration(
            border: element.status != null
                ? Border.all(color: element.status!.getColor)
                : null,
            borderRadius: BorderRadius.circular(16),
            color: element.status?.getColorBackground),
        child: element.timeBooking <= 15
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    element.restaurantName ?? "",
                    style: MyTextStyle.title1
                        .copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    element.showTime,
                    style: MyTextStyle.title1.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: MyColor.colorTextTitleTable),
                  ),
                ],
              )
            : element.timeBooking <= 30
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            element.restaurantName ?? "",
                            style: MyTextStyle.title1.copyWith(
                                fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            element.showTime,
                            style: MyTextStyle.title1.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: MyColor.colorTextTitleTable),
                          ),
                        ],
                      ),
                      Text(
                        element.status?.getName ?? "",
                        style: MyTextStyle.title1.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: element.status?.getColor),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Text(
                            element.restaurantName ?? "",
                            style: MyTextStyle.title1.copyWith(
                                fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            element.showTime,
                            style: MyTextStyle.title1.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: MyColor.colorTextTitleTable),
                          ),
                        ],
                      ),
                      Text(
                        element.status?.getName ?? "",
                        style: MyTextStyle.title1.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: element.status?.getColor),
                      ),
                    ],
                  ),
      ),
    );
  }
}
