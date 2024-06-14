import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation/admin/time_holding_admin.dart';

class LayerHolding extends StatelessWidget {
  const LayerHolding({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        print('---ontapdown');
        TimerHoldingAdmin.startOperation(context: context);
      },
      onTapUp: (_) {
        print('---on tap up');
        TimerHoldingAdmin.stopTimer();
      },
      child: Container(
        height: 72.height,
        width: 100.width,
        // color: Colors.red,
        color: Colors.transparent,
      ),
    );
  }
}
