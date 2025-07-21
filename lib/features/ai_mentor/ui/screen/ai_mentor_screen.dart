import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:josuesos/routes/routes_name.dart';

import '../../../../core/theme/app_colors.dart';
import '../../riverpod/ai_mentor_text_provider.dart';
import '../widgets/audio_wave_widget.dart';

class AiMentorScreen extends ConsumerStatefulWidget {
  const AiMentorScreen({super.key});

  @override
  ConsumerState<AiMentorScreen> createState() => _AiMentorScreenState();
}

class _AiMentorScreenState extends ConsumerState<AiMentorScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(aiMentorTextProvider.notifier);

      notifier.setText('Generating your AI Mentor');
      notifier.startWave();

      Future.delayed(const Duration(seconds: 5), () async {
        notifier.stopWave();
        notifier.setMentorName('AIRA');

        const finalText =
            'Hello Josue, I’m your AI mentor Aira, here to guide you as you build fluency and confidence in English. '
            'With consistent support and personalized motivation, you’re set up for real, lasting progress.';

        notifier.setText('');
        await notifier.animateTextTyping(finalText);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Meet Your Mentor',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30.h),
              Consumer(
                builder: (context, ref, child) {
                  final mentorName = ref.watch(aiMentorTextProvider).mentorName;
                  return Text(
                    mentorName,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  );
                },
              ),
              SizedBox(height: 30.h),
              Center(child: AudioWaveWidget()),
              SizedBox(height: 40.h),
              Consumer(
                builder: (context, ref, child) {
                  final textProvider = ref.watch(aiMentorTextProvider);
                  return Text(
                    textProvider.text == ''
                        ? textProvider.animatedText
                        : textProvider.text,
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  );
                },
              ),
              Spacer(),
              Text('Start Learning'),
              SizedBox(height: 20.h),
              SizedBox(
                width: 100.w,
                child: ElevatedButton(
                  onPressed: () {
                    context.go(RoutesName.parentScreen);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    elevation: 3,
                  ),
                  child: Center(
                    child: Text(
                      'Go',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13.sp,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              // Add your AI mentor content here
            ],
          ),
        ),
      ),
    );
  }
}
