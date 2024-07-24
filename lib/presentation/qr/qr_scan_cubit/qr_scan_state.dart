part of 'qr_scan_cubit.dart';

class QrScanState extends Equatable {
  final double zoomFactor;
  final bool isQrMode;
  const QrScanState({required this.zoomFactor, required this.isQrMode});

  @override
  List<Object> get props => [zoomFactor, isQrMode];

  QrScanState copyWith({
    double? zoomFactor,
    bool? isQrMode,
  }) {
    return QrScanState(
      zoomFactor: zoomFactor ?? this.zoomFactor,
      isQrMode: isQrMode ?? this.isQrMode,
    );
  }
}
