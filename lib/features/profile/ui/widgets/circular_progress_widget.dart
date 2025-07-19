import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';

class CircularProgressWidget extends StatefulWidget {
  final double progress;

  const CircularProgressWidget({super.key, required this.progress});

  @override
  _CircularProgressWidgetState createState() =>
      _CircularProgressWidgetState();
}

class _CircularProgressWidgetState extends State<CircularProgressWidget> {
  late ValueNotifier<double> progressNotifier;

  @override
  void initState() {
    super.initState();
    progressNotifier = ValueNotifier(widget.progress);
  }

  @override
  void dispose() {
    progressNotifier.dispose(); // Dispose of the ValueNotifier when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              child: SimpleCircularProgressBar(
                progressStrokeWidth: 15.0,
                backStrokeWidth: 15.0,
                progressColors: [Color(0xFF2BD1DD), Color(0xFF000000)],
                backColor: Colors.grey[300]!,
                valueNotifier: progressNotifier,
                onGetText: (double value) {
                  return Text(
                    "LV ${value.toInt()}",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black,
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
