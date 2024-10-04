part of 'qr_scan_cubit.dart';

enum OrientationEnum { orientationLeft, orientationRight }

class QrScanState extends Equatable {
  final double zoomFactor;
  final bool isQrMode;
  final OrientationEnum orientation;
  final int idolCallSession;
  const QrScanState(
      {required this.zoomFactor,
      required this.isQrMode,
      required this.orientation,
      required this.idolCallSession});

  @override
  List<Object> get props =>
      [zoomFactor, isQrMode, orientation, idolCallSession];

  QrScanState copyWith({
    double? zoomFactor,
    bool? isQrMode,
    OrientationEnum? orientation,
    int? idolCallSession,
  }) {
    return QrScanState(
      zoomFactor: zoomFactor ?? this.zoomFactor,
      isQrMode: isQrMode ?? this.isQrMode,
      orientation: orientation ?? this.orientation,
      idolCallSession: idolCallSession ?? this.idolCallSession,
    );
  }
}
