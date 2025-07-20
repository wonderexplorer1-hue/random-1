// skill_model.dart
class SkillModel {
  final String skill;
  final String subcategory;
  final Map<String, String> weeklyCommitment;  // Day -> time spent
  final int motivationLevel;

  SkillModel({
    required this.skill,
    required this.subcategory,
    required this.weeklyCommitment,
    required this.motivationLevel,
  });
}
