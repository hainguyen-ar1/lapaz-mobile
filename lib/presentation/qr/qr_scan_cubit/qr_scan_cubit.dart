import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sensors_plus/sensors_plus.dart';

part 'qr_scan_state.dart';

class QrScanCubit extends Cubit<QrScanState> {
  final ValueStream<StatusIdolType> idolCallSessionStream;
  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;
  final Function callBackPopQr;
  int firstCreate = 0;
  QrScanCubit(
      {required this.idolCallSessionStream, required this.callBackPopQr})
      : super(
          const QrScanState(
              zoomFactor: 0.0,
              isQrMode: true,
              orientation: OrientationEnum.orientationRight,
              idolCallSession: 0),
        ) {
    _startListening();
    idolCallSessionStream.listen((event) {
      print('---catch idolCallSessionStream QR: $event');
      if (event.statusIdol != state.idolCallSession && firstCreate > 0) {
        emit(state.copyWith(idolCallSession: event.statusIdol));
      }
      firstCreate++;

      // stopListening();
      // callBackPopQr();

      // changeOrderStack(showOrderStack: false);
    });
  }

  void _startListening() {
    _accelerometerSubscription =
        // ignore: deprecated_member_use
        accelerometerEvents.listen((AccelerometerEvent event) {
      if (event.x < -5) {
        if (state.orientation != OrientationEnum.orientationLeft) {
          emit(state.copyWith(orientation: OrientationEnum.orientationLeft));
        }
      } else if (event.x > 5) {
        if (state.orientation != OrientationEnum.orientationRight) {
          emit(state.copyWith(orientation: OrientationEnum.orientationRight));
        }
      }
    });
  }

  void stopListening() {
    _accelerometerSubscription?.cancel();
    _accelerometerSubscription = null;
  }

  final MobileScannerController controller = MobileScannerController(
    torchEnabled: false,
  );

  void changeZoomFactor({required double zoomFactor}) {
    controller.setZoomScale(zoomFactor);
    emit(state.copyWith(zoomFactor: zoomFactor));
  }

  void changeModeScan() {
    emit(state.copyWith(isQrMode: !state.isQrMode));
  }

  @override
  Future<void> close() {
    controller.dispose();
    stopListening();

    return super.close();
  }
}
