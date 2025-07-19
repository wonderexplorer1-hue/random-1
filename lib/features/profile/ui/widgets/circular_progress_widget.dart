import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';

import '../../viewmodels/progress_provider.dart';

final progressProvider = StateNotifierProvider<ProgressProvider, double>((ref) {
  return ProgressProvider(70.0);
});

class CircularProgressWidget extends ConsumerWidget {
  final double progress;

  const CircularProgressWidget({Key? key, required this.progress})
    : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentProgress = ref.watch(progressProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100.w,
              height: 100.h,
              child: SimpleCircularProgressBar(
                progressStrokeWidth: 15.0,
                backStrokeWidth: 15.0,
                progressColors: [Color(0xFF2BD1DD), Color(0xFF000000)],
                backColor: Colors.grey[300]!,
                valueNotifier: ValueNotifier(currentProgress),
                // Updated to use current progress
                onGetText: (double value) {
                  return Text(
                    "LV ${value.toInt()}",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
