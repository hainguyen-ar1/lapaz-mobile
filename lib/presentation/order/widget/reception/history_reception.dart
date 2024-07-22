import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/model/order/history_order.res.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class HistoryReception extends StatelessWidget {
  const HistoryReception({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height - 264 - 24,
          child: Expanded(
            child: BlocBuilder<ReceptionCubit, ReceptionState>(
              buildWhen: (previous, current) =>
                  previous.orderChange != current.orderChange ||
                  previous.total != current.total,
              builder: (context, state) {
                var data = state.orders;
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return ItemOrderHistory(
                      data: data[index],
                    );
                  },
                );
              },
            ),
          ),
        ),
        const BottomHistoryReception()
      ],
    );
  }
}

class ItemOrderHistory extends StatelessWidget {
  final OrderHistory data;
  const ItemOrderHistory({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    var timeCreate = data.createdAt.toString().revokeTimeZone();
    var timemShow = timeCreate.toFormatTime(formatOutput: 'yyyy/mm/dd hh:mm');
    var itemCount = data.orderProducts?.length ?? 0;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    '#${data.id.toString()}',
                    style: MyTextStyle.weight500With(size: 16, lineHeight: 20)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const Spacer(),
                  Text(
                    timemShow,
                    style: MyTextStyle.weight400With(size: 14, lineHeight: 18)
                        .copyWith(color: MyColor.neutral900),
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              if (data.orderProducts != null && data.orderProducts!.isNotEmpty)
                SizedBox(
                  height: 80.0 * itemCount,
                  child: ListView.builder(
                    itemCount: itemCount,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => ItemProductInOrderHistory(
                      data: data.orderProducts![index],
                    ),
                  ),
                ),
              const Divider(),
              const SizedBox(
                height: 16,
              ),
              Row(
                children: [
                  Text(
                    '${StringContent.total.text}:',
                    style: MyTextStyle.weight400With(size: 14, lineHeight: 18)
                        .copyWith(color: MyColor.neutral700),
                  ),
                  const Spacer(),
                  Text(
                    '${data.total.toString()} ${StringContent.unitCurrency.text}',
                    style: MyTextStyle.weight500With(size: 16, lineHeight: 20)
                        .copyWith(color: MyColor.neutral900),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        Container(
          height: 4,
          width: double.infinity,
          color: MyColor.neutral50,
        )
      ],
    );
  }
}

class ItemProductInOrderHistory extends StatelessWidget {
  final OrderProduct data;
  const ItemProductInOrderHistory({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    var totalPrice = (data.quantity ?? 1) * (data.price ?? 0);
    return Container(
        height: 80,
        alignment: Alignment.topLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxRmYX4OqLGoOrbQXe2XFcDAbNphmu7dgkdQ&s"),
                    fit: BoxFit.cover,
                  ),
                )),
            const SizedBox(
              width: 16,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 6,
                ),
                Text(data.product?.name ?? ''),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3 - 129,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('x${(data.quantity ?? 1).toString()}'),
                      const Spacer(),
                      Text(
                          '${totalPrice.toString()} ${StringContent.unitCurrency.text}'),
                    ],
                  ),
                )
              ],
            ),
          ],
        ));
  }
}

class BottomHistoryReception extends StatelessWidget {
  const BottomHistoryReception({super.key});

  @override
  Widget build(BuildContext context) {
    var totalPaid = context.read<ReceptionCubit>().totalPaid;
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(4, -1), // Shadow position
          ),
        ],
      ),
      padding: const EdgeInsets.only(
        left: 24,
        top: 16,
        right: 24,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(StringContent.total.text),
              const Spacer(),
              Text(
                '$totalPaid ${StringContent.unitCurrency.text}',
                style: MyTextStyle.weight500With(size: 20, lineHeight: 24)
                    .copyWith(color: MyColor.neutral900),
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          SimpleButton(
              type: TypeSimpButton.orange,
              onTap: () {
                _callSquareFunction(
                    total: context.read<ReceptionCubit>().totalPaid);
              },
              content: StringContent.payment.text,
              enable: context.read<ReceptionCubit>().totalPaid > 0,
              textStyle: MyTextStyle.weight700With(size: 20, lineHeight: 24)
                  .copyWith(color: Colors.white),
              width: MediaQuery.of(context).size.width / 3 - 48,
              height: 52)
        ],
      ),
    );
  }

  Future<void> _callSquareFunction({required int total}) async {
    const platform = MethodChannel('com.amco.square/channelSquare');
    try {
      final String result =
          await platform.invokeMethod('callSquareFunction', total);
      print('---invokeMethod: $result');
    } on PlatformException catch (e) {
      print("Failed to call Square function: '${e.message}'.");
    }
  }
}
