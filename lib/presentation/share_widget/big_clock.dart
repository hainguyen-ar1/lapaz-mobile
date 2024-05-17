import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class BigClock extends StatefulWidget {
  const BigClock({super.key});

  @override
  State<BigClock> createState() => _BigClockState();
}

class _BigClockState extends State<BigClock> {
  @override
  Widget build(BuildContext context) {
    var date = DateTime.now();
    var time = DateFormat('HH:mm:ss').format(date);
    // Future.delayed(const Duration(seconds: 1), () {
    //   if (mounted) {
    //     setState(() {});
    //   }
    // });
    return Text(
      time,
      style: MyTextStyle.weight700With(size: 120, lineHeight: 150 / 120)
          .copyWith(color: Colors.white),
    );
  }
}
