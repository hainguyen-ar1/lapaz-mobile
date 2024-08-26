import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/model/order/history_order.res.dart';
import 'package:lapaz/data/model/order/note_square.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:vibration/vibration.dart';

class HistoryReception extends StatelessWidget {
  const HistoryReception({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocBuilder<ReceptionCubit, ReceptionState>(
            buildWhen: (previous, current) =>
                previous.orderChange != current.orderChange ||
                previous.total != current.total ||
                previous.status != current.status,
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
    var timemShow = timeCreate.toFormatTime(formatOutput: 'yyyy/MM/dd hh:mm');
    var itemCount = data.orderProducts?.length ?? 0;
    return Column(
      children: [
        Padding(
          padding:
              EdgeInsets.only(left: 24.width, top: 24.height, right: 24.width),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    '#${data.id.toString()}',
                    style: MyTextStyle.weight500With(
                            size: 16.height, lineHeight: 20.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const Spacer(),
                  Text(
                    timemShow,
                    style: MyTextStyle.weight400With(
                            size: 14.height, lineHeight: 18.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                ],
              ),
              SizedBox(
                height: 16.height,
              ),
              if (data.orderProducts != null && data.orderProducts!.isNotEmpty)
                SizedBox(
                  height: 80.height * itemCount,
                  child: ListView.builder(
                    itemCount: itemCount,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => ItemProductInOrderHistory(
                      data: data.orderProducts![index],
                    ),
                  ),
                ),
              const Divider(),
              SizedBox(
                height: 16.height,
              ),
              Row(
                children: [
                  Text(
                    '${StringContent.total.text}:',
                    style: MyTextStyle.weight400With(
                            size: 14.height, lineHeight: 18.height)
                        .copyWith(color: MyColor.neutral700),
                  ),
                  const Spacer(),
                  Text(
                    '${data.total.toString()} ${StringContent.unitCurrency.text}',
                    style: MyTextStyle.weight500With(
                            size: 16.height, lineHeight: 20.height)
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
          height: 4.height,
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
        height: 80.height,
        alignment: Alignment.topLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                height: 64.height,
                width: 64.width,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(16.height),
                  ),
                  child: Image.network(
                    data.product?.image ?? '',
                    height: 64.height,
                    width: 64.height,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        AssetPath().icNoImage,
                        fit: BoxFit.fill,
                        width: double.infinity,
                      );
                    },
                  ),
                )),
            SizedBox(
              width: 16.width,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 6.height,
                ),
                Text(
                  data.product?.name ?? '',
                  style: MyTextStyle.weight500With(
                          size: 14.height, lineHeight: 18.height)
                      .copyWith(color: MyColor.neutral500),
                ),
                SizedBox(
                  height: 16.height,
                ),
                Container(
                  // width: 242.width,
                  width: MediaQuery.of(context).size.width / 3 - 131.width,
                  // color: Colors.red,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'x${(data.quantity ?? 1).toString()}',
                        style: MyTextStyle.weight400With(
                                size: 14.height, lineHeight: 18.height)
                            .copyWith(color: MyColor.neutral700),
                      ),
                      const Spacer(),
                      Text(
                        '${totalPrice.toString()} ${StringContent.unitCurrency.text}',
                        style: MyTextStyle.weight400With(
                                size: 14.height, lineHeight: 18.height)
                            .copyWith(color: MyColor.neutral700),
                      ),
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
    return BlocBuilder<ReceptionCubit, ReceptionState>(
      buildWhen: (previous, current) =>
          previous.ableShowPaymentDialog != current.ableShowPaymentDialog,
      builder: (context, state) {
        return StreamBuilder<PaymentResult?>(
            stream: context
                .read<ReceptionCubit>()
                .paymentResultStream
                .asBroadcastStream(),
            builder: (context, snapshot) {
              if (snapshot.data != null &&
                  snapshot.data!.isSuccess &&
                  state.ableShowPaymentDialog) {
                print(
                    '----stream payment success: Transaction : ${snapshot.data!.transactionId}');
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.read<ReceptionCubit>().disableDialogPayment();
                  showPaymentResultSuccess(
                      context: context,
                      strInvokedChannel: snapshot.data!.message ?? '');
                });
                // showPaymentResultSuccess(context: context);
              } else if (snapshot.data != null &&
                  !snapshot.data!.isSuccess &&
                  state.ableShowPaymentDialog) {
                print(
                    '----stream payment error : Error : ${snapshot.data!.message}');
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.read<ReceptionCubit>().disableDialogPayment();
                  showPaymentResultFailure(
                      context: context,
                      strInvokedChannel: snapshot.data!.message ?? '');
                });
              }
              context.read<ReceptionCubit>().disableDialogPayment();
              return Container(
                height: 132.height,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4.height,
                      offset: const Offset(4, -1), // Shadow position
                    ),
                  ],
                ),
                padding: EdgeInsets.only(
                  left: 24.width,
                  top: 16.height,
                  right: 24.width,
                ),
                child: BlocBuilder<ReceptionCubit, ReceptionState>(
                  buildWhen: (previous, current) =>
                      previous.orderChange != current.orderChange ||
                      previous.total != current.total,
                  builder: (context, state) {
                    return Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              StringContent.amount.text,
                              style: MyTextStyle.weight500With(
                                      size: 14.height, lineHeight: 18.height)
                                  .copyWith(color: MyColor.neutral500),
                            ),
                            const Spacer(),
                            Text(
                              '${state.total} ${StringContent.unitCurrency.text}',
                              style: MyTextStyle.weight500With(
                                      size: 20.height, lineHeight: 24.height)
                                  .copyWith(color: MyColor.neutral900),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 16.height,
                        ),
                        Container(),
                        DokunDokunButton(
                            type: TypeSimpButton.orange,
                            onTap: () {
                              context
                                  .read<ReceptionCubit>()
                                  .updateStatusShowDialogPayment(show: true);
                              showPopupConfirmPayment(
                                  context: context, total: state.total);
                            },
                            content: StringContent.payment.text,
                            enable: state.orders.isNotEmpty,
                            textStyle: MyTextStyle.weight700With(
                                    size: 20.height, lineHeight: 24.height)
                                .copyWith(color: Colors.white),
                            width: MediaQuery.of(context).size.width / 3 -
                                48.width,
                            height: 52.height),
                      ],
                    );
                  },
                ),
              );
            });
      },
    );
  }

  void showPaymentResultSuccess(
      {required BuildContext context, required String strInvokedChannel}) {
    context.showDialogVertical(
        title:
            '${StringContent.paymentSuccess.text}\n${StringContent.paymentSuccess.us}',
        content: strInvokedChannel,
        // content: StringContent.paymentSuccessDes.text,
        iconTop: Image.asset(
          AssetPath().icSuccess,
          width: 80.width,
          height: 80.height,
        ),
        canClickOutside: true,
        buttonLv1: SimpleButton(
            type: TypeSimpButton.orange,
            content:
                '${StringContent.backButton.text} ${StringContent.backButton.us}',
            width: 312.width,
            height: 52.height,
            onTap: () {
              Navigator.of(context).pop();
              context
                  .read<NavbarCubit>()
                  .changeOrderStack(showOrderStack: false);
            }));
  }

  void showPaymentResultFailure(
      {required BuildContext context, required String strInvokedChannel}) {
    context.showDialogVertical(
      title:
          '${StringContent.paymentFailure.text}\n${StringContent.paymentFailure.us}',
      content: strInvokedChannel,
      // content: StringContent.paymentFailureDes.text,
      iconTop: Image.asset(
        AssetPath().icFailure,
        width: 80.width,
        height: 80.height,
      ),
      canClickOutside: true,
      buttonLv1: SimpleButton(
          type: TypeSimpButton.orange,
          content: '${StringContent.retry.text} ${StringContent.retry.us}',
          width: 312.width,
          height: 52.height,
          onTap: () {
            context.pop();
            var listOrder = toNoteSquare(
                orders: context.read<ReceptionCubit>().state.orders);
            List<String> jsonListNote = listOrder.map((item) {
              Map<String, dynamic> jsonMap = item.toJson();
              return jsonEncode(jsonMap);
            }).toList();

            print('---jsonStringList : ${jsonListNote.toString()}');
            callSquareFunction(
                total: context.read<ReceptionCubit>().totalPaid,
                context: context,
                listItems: jsonListNote.toString());
          }),
      buttonLv2: SimpleButton(
          type: TypeSimpButton.orange2,
          content:
              '${StringContent.callStaff.text} ${StringContent.callStaff.us}',
          width: 312.width,
          height: 52.height,
          onTap: () async {
            context.read<LoadingCubit>().makeLoading(seconds: 10);
            await context.read<AuthenticationRepository>().callStaff();
            context.read<LoadingCubit>().makeNoneLoading();
            context.pop();
          }),
    );
  }
}

List<ItemOrderSquare> toNoteSquare({required List<OrderHistory>? orders}) {
  List<ItemOrderSquare> items = [];
  orders?.forEach((element) {
    element.orderProducts?.forEach((orderProduct) {
      items.add(ItemOrderSquare(
          name: orderProduct.product?.name ?? "",
          quantity: orderProduct.quantity ?? 0,
          totalPrice:
              (orderProduct.price ?? 0) * (orderProduct.quantity ?? 0)));
    });
  });
  return items;
}

void showPopupConfirmPayment(
    {required BuildContext context, required int total}) async {
  context.showDialogVerticalPayment(
    title: StringContent.paymentTitle.text,
    content: StringContent.chooseMethodPayment.text,
    canClickOutside: false,
    buttonLv1: SimpleButton(
      type: TypeSimpButton.orange,
      content: ' \n ',
      width: 312.width,
      height: 52.height,
      onTap: () {
        context
            .read<ReceptionCubit>()
            .updateStatusShowDialogPayment(show: false);
        context.pop();
        var listOrder =
            toNoteSquare(orders: context.read<ReceptionCubit>().state.orders);
        print('--listOrder: ${listOrder}');
        // List<String> jsonStringList = listOrder.map((item) {
        //   Map<String, dynamic> jsonMap = item.toJson();
        //   return jsonEncode(jsonMap);
        // }).toList();

        // print('---jsonStringList : ${jsonStringList.toString()}');
        // callSquareFunction(
        //     total: total,
        //     listItems: jsonStringList.toString(),
        //     context: context);
        List<String> jsonStringList = listOrder.map((item) {
          Map<String, dynamic> jsonMap = item.toJson();
          return jsonEncode(jsonMap);
        }).toList();

        String finalJsonString = '[';
        int currentLength = finalJsonString.length;

        for (int i = 0; i < jsonStringList.length; i++) {
          String jsonItem = jsonStringList[i];

          // Kiểm tra nếu thêm item này vào sẽ vượt quá 500 ký tự
          if (currentLength + jsonItem.length + 1 > 500) {
            break; // Dừng lại nếu vượt quá 500 ký tự
          }

          // Thêm item vào chuỗi JSON
          if (i > 0) {
            finalJsonString +=
                ','; // Thêm dấu phẩy nếu không phải item đầu tiên
          }
          finalJsonString += jsonItem;
          currentLength = finalJsonString.length;
        }

        finalJsonString += ']';

        print('---finalJsonString: ${finalJsonString}');

        callSquareFunction(
          total: total,
          listItems: finalJsonString,
          context: context,
        );
      },
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: <TextSpan>[
            TextSpan(
              text: '${StringContent.paymentNow.text}\n',
              style: MyTextStyle.weight700With(
                  size: 16.height, lineHeight: 23.height),
            ),
            TextSpan(
                text: StringContent.dontCash.text,
                style: MyTextStyle.weight700With(
                    size: 12.height, lineHeight: 17.height)),
          ],
        ),
      ),
    ),
    buttonLv2: SimpleButton(
      type: TypeSimpButton.orange2,
      content: '',
      width: 312.width,
      height: 52.height,
      onTap: () async {
        context.showLoadingDialog(
          callback: (dContext) async {
            var res = await context.read<ReceptionCubit>().paymentLate();
            // ignore: use_build_context_synchronously
            dContext.pop();
            res.when(
              success: (success) {
                context
                    .read<NavbarCubit>()
                    .changeOrderStack(showOrderStack: false);
                context.pop();
              },
              error: (error) {
                context.showErrorDialog(
                  title: error.title ?? '',
                  content: error.content ?? '',
                );
              },
            );
          },
        );
      },
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: <TextSpan>[
            TextSpan(
              text: '${StringContent.paymentAfter.text}\n',
              style: MyTextStyle.weight700With(
                  size: 16.height, lineHeight: 23.height),
            ),
            TextSpan(
                text: StringContent.needCash.text,
                style: MyTextStyle.weight700With(
                    size: 12.height, lineHeight: 17.height)),
          ],
        ),
      ),
    ),
    buttonLv3: WrapDisableMultiClick(
      onTap: () {
        context.pop();
        context
            .read<ReceptionCubit>()
            .updateStatusShowDialogPayment(show: false);
      },
      child: Text(
        StringContent.cancel.text,
        style: MyTextStyle.weight700With(size: 16.height, lineHeight: 23.height)
            .copyWith(color: MyColor.error500),
      ),
    ),
    onPopScope: () {
      context.read<ReceptionCubit>().updateStatusShowDialogPayment(show: false);
    },
  );
}

Future<void> callSquareFunction(
    {required int total,
    required String listItems,
    required BuildContext context}) async {
  try {
    final Map<String, dynamic> arguments = {
      'total': total,
      'listItems': listItems,
    };
    final String mapArgument = jsonEncode(arguments);

    final String result = await context
        .read<ReceptionCubit>()
        .platform
        .invokeMethod('callSquareFunction', mapArgument);
    print('---invokeMethod: $result');
  } on PlatformException catch (e) {
    print("Failed to call Square function: '${e.message}'.");
  }
}
