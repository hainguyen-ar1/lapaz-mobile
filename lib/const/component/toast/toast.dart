import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ToastWidget extends StatelessWidget {
  final Color color;
  final String msg;
  const ToastWidget({Key? key, required this.msg, required this.color})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 17.0, vertical: 13.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: color,
      ),
      child: Text(
        msg,
        style: MyTextStyle.body1.copyWith(color: Colors.black, fontSize: 16),
      ),
    );
  }
}

void showToast(
    {required BuildContext context,
    required String msg,
    required Color color,
    int? timeHint}) {
  FToast fToast = FToast();
  fToast.init(context);
  return fToast.showToast(
      child: ToastWidget(msg: msg, color: color),
      gravity: ToastGravity.BOTTOM,
      toastDuration: Duration(seconds: timeHint ?? 4),
      positionedToastBuilder: (context, child) {
        return Center(
            child: Column(
          children: [
            const SizedBox(height: 14),
            child,
          ],
        ));
      });
}
