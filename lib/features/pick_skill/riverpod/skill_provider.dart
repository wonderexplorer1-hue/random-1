import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/skill_pick_model.dart';

final skillListProvider = Provider<List<SkillPickModel>>((ref) {
  return [
    SkillPickModel(
      title: "Productivity & Focus",
      image: "assets/images/card1.png",
      description: "Motivation Author",
      authors: "- James Clear",
    ),
    SkillPickModel(
      title: "Public Speaking",
      image: "assets/images/card2.png",
      description: "Public Speakers",
      authors: "- Simon Sinek\n- Tony Robbins",
    ),
    SkillPickModel(
      title: "Creative Writing",
      image: "assets/images/card3.png",
      description: "Motivation Author",
      authors: "- James Clear\n- Brene Brown\n- Martin Luther King Jr",
    ),
    SkillPickModel(
      title: "Fitness & Health",
      image: "assets/images/card4.png",
      description: "Public Speakers",
      authors: "- Simon Sinek\n- Tony Robbins\n- Oprah Winfrey",
    ),
    SkillPickModel(
      title: "Language Learning",
      image: "assets/images/card5.png",
      description: "Public Speakers",
      authors: "- Simon Sinek\n- Tony Robbins\n- Oprah Winfrey",
    ),
    // Add more SkillModel entries here...
  ];
});
