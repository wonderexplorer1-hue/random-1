import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProgressProvider extends StateNotifier<double> {
  ProgressProvider(double initialProgress) : super(initialProgress);

  void updateProgress(double newProgress) {
    if (newProgress < 0.0 || newProgress > 100.0) {
      throw ArgumentError('Progress must be between 0 and 100');
    }
    state = newProgress;
  }
}