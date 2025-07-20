import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../riverpod/ai_mentor_text_provider.dart';

class AudioWaveWidget extends ConsumerStatefulWidget {
  const AudioWaveWidget({super.key});

  @override
  ConsumerState<AudioWaveWidget> createState() => _AudioWaveWidgetState();
}

class _AudioWaveWidgetState extends ConsumerState<AudioWaveWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _barAnimations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..addListener(() {
      setState(() {});
    });

    _barAnimations = List.generate(4, (index) {
      double begin = 0.2 + (index * 0.05);
      double end = 0.8 - (index * 0.05);
      return Tween<double>(begin: begin, end: end).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index * 0.2,
            0.8 + (index * 0.05),
            curve: Curves.easeInOutSine,
          ),
        ),
      );
    });
  }

  @override
  void didUpdateWidget(covariant AudioWaveWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncWithRiverpod();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncWithRiverpod();
  }

  void _syncWithRiverpod() {
    final isPlaying = ref.read(aiMentorTextProvider).isWavePlaying;
    if (isPlaying && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!isPlaying && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(aiMentorTextProvider, (_, __) {
      _syncWithRiverpod();
    });

    return Container(
      width: 150.w,
      height: 150.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black,
        border: Border.all(color: const Color(0xFF2BD1DD), width: 9.0),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(4, (index) {
            double barHeight = (_barAnimations[index].value * 40) + 10;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2.0),
              child: Container(
                width: 8,
                height: barHeight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
