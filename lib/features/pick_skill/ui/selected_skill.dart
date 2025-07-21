import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../riverpod/select_skill_provider.dart';

class SelectedSkill extends ConsumerWidget {
  const SelectedSkill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languages = ref.watch(languageListProvider);
    final selectedLanguage = ref.watch(selectedLanguageProvider);
    final learningValue = ref.watch(learningSliderProvider);
    final nicknameController = ref.watch(nicknameControllerProvider);
    final acceptedTerms = ref.watch(acceptedTermsProvider);

    final days = ref.watch(weeklyDaysProvider);
    final times = ref.watch(weeklyTimesProvider);
    final heights = ref.watch(weeklyHeightsProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  "Additional info",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 20),

              // Skill Info Card
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey[300],
                ),
                child: Column(
                  children: [
                    Container(
                      height: 150,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(10),
                        ),
                        image: DecorationImage(
                          image: AssetImage('assets/images/card6.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.all(12),
                      child: const Text(
                        "Language Learning",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              blurRadius: 4,
                              color: Colors.black54,
                              offset: Offset(1, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Color(0xff1A1A1A),
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(10),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Motivations Authors",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "- Benny Lewis  - Nelson Mandela  - Noam Chomsky  - Tim Doner",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                "Choose a language",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 17,
                runSpacing: 12,
                children:
                    languages.map((lang) {
                      final isSelected = lang == selectedLanguage;
                      return GestureDetector(
                        onTap:
                            () =>
                                ref
                                    .read(selectedLanguageProvider.notifier)
                                    .state = lang,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.black,
                            border:
                                isSelected
                                    ? Border.all(color: Colors.cyan, width: 2)
                                    : null,
                          ),
                          child: Text(
                            lang,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              ),

              const SizedBox(height: 24),
              const Text(
                "Set weekly time commitment",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(days.length, (index) {
                  return Column(
                    children: [
                      Container(
                        height: 160,
                        width: 30,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Container(
                              height: heights[index],
                              width: 30,
                              color: Colors.cyan,
                            ),
                            Positioned(
                              top: 0,
                              child: Container(
                                width: 30,
                                height: 20,
                                color: Colors.black,
                                alignment: Alignment.center,
                                child: Text(
                                  days[index],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(times[index], style: const TextStyle(fontSize: 12)),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 24),
              const Text(
                "How much do you want to learn this skill?",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              SizedBox(height: 14),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("1"), Text("3"), Text("5")],
              ),
              SizedBox(height: 6),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  thumbShape: SliderComponentShape.noThumb,
                  overlayShape: SliderComponentShape.noThumb,
                ),
                child: Slider(
                  value: learningValue,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: learningValue.round().toString(),
                  activeColor: Colors.cyan,
                  onChanged: (value) {
                    ref.read(learningSliderProvider.notifier).state = value;
                  },
                ),
              ),

              const SizedBox(height: 24),
              const Text("Nickname?", style: TextStyle(fontSize: 16)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: acceptedTerms,
                    onChanged:
                        (value) =>
                            ref.read(acceptedTermsProvider.notifier).state =
                                value ?? false,
                  ),
                  const Expanded(
                    child: Text(
                      "You have read and understand our private policy and terms and conditions",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),
              Center(
                child: ElevatedButton(
                  onPressed:
                      acceptedTerms
                          ? () {
                            final lang = ref.read(selectedLanguageProvider);
                            final nick = nicknameController.text;
                            final value = ref.read(learningSliderProvider);
                            debugPrint(
                              "Language: $lang, Nickname: $nick, Intensity: $value",
                            );
                            // Handle review logic
                          }
                          : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Review",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
