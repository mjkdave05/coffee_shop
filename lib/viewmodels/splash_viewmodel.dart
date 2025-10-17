import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashViewModel extends StateNotifier<SplashState> {
  SplashViewModel() : super(const SplashState()) {
    _startSplash();
  }

  Timer? _timer;

  void _startSplash() {
    // Simulate initialization
    const totalDuration = Duration(seconds: 3);
    const progressInterval = Duration(milliseconds: 50);

    _timer = Timer.periodic(progressInterval, (timer) {
      final elapsed = timer.tick * progressInterval.inMilliseconds;
      final progress = elapsed / totalDuration.inMilliseconds;

      if (progress >= 1.0) {
        state = state.copyWith(progress: 1.0, isCompleted: true);
        _timer?.cancel();
      } else {
        state = state.copyWith(progress: progress);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

class SplashState {
  final double progress;
  final bool isCompleted;

  const SplashState({
    this.progress = 0.0,
    this.isCompleted = false,
  });

  SplashState copyWith({
    double? progress,
    bool? isCompleted,
  }) {
    return SplashState(
      progress: progress ?? this.progress,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// Provider for splash screen state
final splashProvider = StateNotifierProvider.autoDispose<SplashViewModel, SplashState>((ref) {
  return SplashViewModel();
});