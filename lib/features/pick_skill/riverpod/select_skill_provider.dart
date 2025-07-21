import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final languageListProvider = Provider<List<String>>((ref) => [
  "English",
  "Spanish",
  "French",
  "Japanese",
  "German",
  "Chinese",
]);

final selectedLanguageProvider = StateProvider<String>((ref) => "English");

final weeklyDaysProvider = Provider<List<String>>((ref) =>
['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT']);
final weeklyTimesProvider = Provider<List<String>>((ref) =>
['4h20m', '6h20m', '0m', '5h10m', '0m', '9h', '0m']);
final weeklyHeightsProvider = Provider<List<double>>((ref) =>
[60, 90, 0, 75, 0, 120, 0]);

final learningSliderProvider = StateProvider<double>((ref) => 3);

final acceptedTermsProvider = StateProvider<bool>((ref) => false);

final nicknameControllerProvider =
Provider<TextEditingController>((ref) => TextEditingController());
