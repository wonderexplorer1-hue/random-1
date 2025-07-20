class AiMentorTextState {
  final String mentorName;
  final String text;
  final bool isWavePlaying;

  AiMentorTextState({
    required this.mentorName,
    required this.text,
    this.isWavePlaying = false,
  });

  AiMentorTextState copyWith({
    String? mentorName,
    String? text,
    bool? isWavePlaying,
  }) {
    return AiMentorTextState(
      mentorName: mentorName ?? this.mentorName,
      text: text ?? this.text,
      isWavePlaying: isWavePlaying ?? this.isWavePlaying,
    );
  }
}
