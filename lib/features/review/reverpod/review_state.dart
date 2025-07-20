import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/model/review_model.dart';

class SkillNotifier extends StateNotifier<SkillModel> {
  SkillNotifier()
      : super(SkillModel(
    skill: 'Language Learning',
    subcategory: 'English',
    weeklyCommitment: {
      'Sunday': '4h20m',
      'Monday': '6h20m',
      'Tuesday': '0m',
      'Wednesday': '5h10m',
      'Thursday': '0m',
      'Friday': '9h',
      'Saturday': '0m',
    },
    motivationLevel: 3,
  ));

  void updateMotivationLevel(int level) {
    state = SkillModel(
      skill: state.skill,
      subcategory: state.subcategory,
      weeklyCommitment: state.weeklyCommitment,
      motivationLevel: level,
    );
  }

  void updateCommitment(String day, String commitment) {
    final updatedCommitment = Map<String, String>.from(state.weeklyCommitment);
    updatedCommitment[day] = commitment;

    state = SkillModel(
      skill: state.skill,
      subcategory: state.subcategory,
      weeklyCommitment: updatedCommitment,
      motivationLevel: state.motivationLevel,
    );
  }
}


