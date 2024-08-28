import 'package:equatable/equatable.dart';

class SplashState extends Equatable {
  final SplashStatus splashStatus;
  final int totalDowload;
  final int currentDowload;

  const SplashState({
    required this.splashStatus,
    required this.totalDowload,
    required this.currentDowload,
  });

  @override
  List<Object?> get props => [splashStatus, totalDowload, currentDowload];

  SplashState copyWith({
    SplashStatus? splashStatus,
    int? totalDowload,
    int? currentDowload,
  }) {
    return SplashState(
      splashStatus: splashStatus ?? this.splashStatus,
      totalDowload: totalDowload ?? this.totalDowload,
      currentDowload: currentDowload ?? this.currentDowload,
    );
  }
}

enum SplashStatus { initial, loading, success, error }
