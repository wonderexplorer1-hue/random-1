import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'ai_mentor_text_state.dart';

final aiMentorTextProvider = StateNotifierProvider<AiMentorTextStateNotifier, AiMentorTextState>((ref) {
  return AiMentorTextStateNotifier();
});

class AiMentorTextStateNotifier extends StateNotifier<AiMentorTextState> {
  AiMentorTextStateNotifier() : super(AiMentorTextState(mentorName: '', text: '', isWavePlaying: false));

  void setMentorName(String name) {
    state = state.copyWith(mentorName: name);
  }

  void setText(String text) {
    state = state.copyWith(text: text);
  }

  void startWave() {
    state = state.copyWith(isWavePlaying: true);
  }

  void stopWave() {
    state = state.copyWith(isWavePlaying: false);
  }
}
