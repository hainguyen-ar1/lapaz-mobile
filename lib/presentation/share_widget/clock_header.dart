import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ClockHeader extends StatefulWidget {
  const ClockHeader({super.key});

  @override
  State<ClockHeader> createState() => _ClockHeaderState();
}

class _ClockHeaderState extends State<ClockHeader> {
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
      style: MyTextStyle.weight500With(size: 20, lineHeight: 24 / 20)
          .copyWith(color: Colors.white),
    );
  }
}
