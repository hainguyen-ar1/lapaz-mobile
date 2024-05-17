import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/widget/reception/detail_reception.dart';
import 'package:lapaz/presentation/order/widget/reception/header_reception.dart';
import 'package:lapaz/presentation/order/widget/reception/history_reception.dart';

class ReceptionOrder extends StatelessWidget {
  const ReceptionOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReceptionCubit, ReceptionState>(
      buildWhen: (previous, current) =>
          previous.showHistory != current.showHistory,
      builder: (context, state) {
        return Column(
          children: [
            HeaderReception(
              showHistory: state.showHistory,
            ),
            Expanded(
              child: state.showHistory
                  ? const HistoryReception()
                  : const DetailReception(),
            ),
          ],
        );
      },
    );
  }
}
