import 'package:flutter/material.dart';

class SettingsWidget extends StatelessWidget {
  const SettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> settingsItems = [
      {'label': 'Dark Mode', 'disabled': false},
      {'label': 'Change Profile Image', 'disabled': false},
      {'label': 'Change Name', 'disabled': false},
      {'label': 'Terms and Conditions', 'disabled': false},
      {'label': 'Privacy Policy', 'disabled': false},
      {'label': 'Upgrade', 'disabled': true},
    ];

    return Container(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        margin: const EdgeInsets.all(16.0),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: settingsItems.length,
          itemBuilder: (context, index) {
            final item = settingsItems[index];
            final isLastItem = index == settingsItems.length - 1;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Text(
                    item['label'],
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w500,
                      color:
                          item['disabled']
                              ? Colors.grey[500]
                              : Colors.grey[800],
                    ),
                  ),
                ),

                if (!isLastItem)
                  Divider(color: Colors.grey[300], height: 0, thickness: 1),
              ],
            );
          },
        ),
      ),
    );
  }
}
