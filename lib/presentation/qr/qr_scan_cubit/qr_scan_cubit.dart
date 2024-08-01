import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

part 'qr_scan_state.dart';

class QrScanCubit extends Cubit<QrScanState> {
  QrScanCubit()
      : super(
          const QrScanState(
            zoomFactor: 0.0,
            isQrMode: true,
          ),
        ) {}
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
    return super.close();
  }
}
