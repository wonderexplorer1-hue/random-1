import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:josuesos/features/profile/ui/widgets/circular_progress_widget.dart';
import 'package:josuesos/features/profile/ui/widgets/header_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HeaderWidget(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CircularProgressWidget( progress: 100, )
          ],
        ),
      ),
    );
  }
}
