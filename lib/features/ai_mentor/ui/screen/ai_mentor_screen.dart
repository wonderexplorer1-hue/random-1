import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/audio_wave_widget.dart';

class AiMentorScreen extends StatelessWidget {
  const AiMentorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(
          child: Text(
            'Meet Your Mentor',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 60),
                Text("AIRA", style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),),
            SizedBox(height: 12),
                Center(child: AudioWaveWidget())
            // Add your AI mentor content here

          ],
        ),
      ),
    );
  }
}
