import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:josuesos/features/review/reverpod/review_state.dart';
import '../data/model/review_model.dart';

final skillProvider = StateNotifierProvider<SkillNotifier, SkillModel>((ref) {
  return SkillNotifier();
});
