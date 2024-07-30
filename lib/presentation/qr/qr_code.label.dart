import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

// ignore: must_be_immutable
class QrCodeLabel extends StatelessWidget {
  final Function scanFailure;
  final bool outsideOrder;
  QrCodeLabel({
    super.key,
    required this.barcodes,
    required this.scanFailure,
    required this.outsideOrder,
  });

  final Stream<BarcodeCapture> barcodes;
  bool ableAddOnlyOnce = true;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: barcodes,
      builder: (streamContext, snapshot) {
        final scannedBarcodes = snapshot.data?.barcodes ?? [];
        var toal = context.read<ReceptionCubit>().totalPaid;

        if (scannedBarcodes.isEmpty) {
          return Text(
            '$toal',
            overflow: TextOverflow.fade,
            style: const TextStyle(color: Colors.white),
          );
        }
        if (scannedBarcodes.first.displayValue != null) {
          if (ableAddOnlyOnce) {
            context.read<ReceptionCubit>().searchByJan(
                jancode: scannedBarcodes.first.displayValue ?? '',
                onSuccess: () {
                  context.pop();
                  if (outsideOrder) {
                    context
                        .read<NavbarCubit>()
                        .changeOrderStack(showOrderStack: true);
                  }
                },
                onFailure: () {
                  scanFailure();
                });
          }
          ableAddOnlyOnce = false;
        }

        return Text(
          scannedBarcodes.first.displayValue ?? 'No display value.',
          overflow: TextOverflow.fade,
          style: const TextStyle(color: Colors.white),
        );
      },
    );
  }
}
