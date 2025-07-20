class AiMentorTextState {
  final String mentorName;
  final String text;
  final String animatedText;
  final bool isWavePlaying;

  AiMentorTextState({
    required this.mentorName,
    required this.text,
    required this.animatedText,
    this.isWavePlaying = false,
  });

  AiMentorTextState copyWith({
    String? mentorName,
    String? text,
    String? animatedText,
    bool? isWavePlaying,
  }) {
    return AiMentorTextState(
      mentorName: mentorName ?? this.mentorName,
      text: text ?? this.text,
      animatedText: animatedText ?? this.animatedText,
      isWavePlaying: isWavePlaying ?? this.isWavePlaying,
    );
  }
}
