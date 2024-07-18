import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/order/widget/reception/item_order.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class DetailReception extends StatelessWidget {
  const DetailReception({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height -
              264 -
              24, //24 safe area header
          child: Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return const ItemOrder();
                },
              ),
            ),
          ),
        ),
        const BottomDetailReception(),
      ],
    );
  }
}

class BottomDetailReception extends StatelessWidget {
  const BottomDetailReception({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: Offset(4, -1), // Shadow position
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
              Spacer(),
              Text('550円'),
            ],
          ),
          SizedBox(
            height: 16,
          ),
          SimpleButton(
              type: TypeSimpButton.orange,
              onTap: _callSwiftFunction,
              content: "注文確定 (Comfirm)",
              width: MediaQuery.of(context).size.width / 3 - 48,
              height: 52)
        ],
      ),
    );
  }

  Future<void> _callSwiftFunction() async {
    const platform = MethodChannel('com.amco.square/channelSquare');
    try {
      final String result = await platform.invokeMethod('callSquareFunction');
      print(result);
    } on PlatformException catch (e) {
      print("Failed to call Swift function: '${e.message}'.");
    }
  }
}
