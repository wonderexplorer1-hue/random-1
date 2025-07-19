import 'package:flutter/cupertino.dart';
import 'package:gradient_progress_bar/gradient_progress_bar.dart';

class CustomGradientProgressBar extends StatelessWidget {
  const CustomGradientProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GradientProgressIndicator([
          Color(0xff000000),
          Color(0xff2BD1DD),
          Color(0xff000000),
          Color(0xff2BD1DD),
          Color(0xff2BD1DD),
        ], 0.9),
      ],
    );
  }
}
