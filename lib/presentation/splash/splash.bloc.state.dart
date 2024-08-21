import 'package:equatable/equatable.dart';

class SplashState extends Equatable {
  final SplashStatus splashStatus;

  const SplashState({
    required this.splashStatus,
  });

  @override
  List<Object?> get props => [splashStatus];

  SplashState copyWith({
    SplashStatus? splashStatus,
  }) {
    return SplashState(
      splashStatus: splashStatus ?? this.splashStatus,
    );
  }
}

enum SplashStatus { initial, loading, success, error }
