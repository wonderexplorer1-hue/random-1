import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatMessage {
  final String sender;
  final String message;

  ChatMessage({required this.sender, required this.message});
}

class ChatNotifier extends StateNotifier<List<ChatMessage>> {
  ChatNotifier() : super([
    ChatMessage(sender: 'other', message: 'Hello! How can I assist you in learning English today?'),
    ChatMessage(sender: 'user', message: 'I want to improve my speaking skills.'),
    ChatMessage(sender: 'other', message: 'Great! What aspect of speaking would you like to focus on? Pronunciation, fluency, or vocabulary?'),
    ChatMessage(sender: 'user', message: 'I think pronunciation would be a good place to start.'),
    ChatMessage(sender: 'other', message: 'Perfect! Let’s start with some basic sounds. Repeat after me: "Th" as in "thank you".'),
    ChatMessage(sender: 'user', message: 'Th... Thank you.'),
    ChatMessage(sender: 'other', message: 'Excellent! Now let’s practice the sound "Sh" as in "she".'),
    ChatMessage(sender: 'user', message: 'Sh... She.'),
    ChatMessage(sender: 'other', message: 'Great! How do you feel about your progress so far?'),
    ChatMessage(sender: 'user', message: 'I feel more confident already.'),
    ChatMessage(sender: 'other', message: 'That’s awesome! Let’s move on to some common English phrases. Repeat after me: "How are you?"'),
    ChatMessage(sender: 'user', message: 'How are you?'),
    ChatMessage(sender: 'other', message: 'Well done! Now, try saying "I am doing well, thank you."'),
    ChatMessage(sender: 'user', message: 'I am doing well, thank you.'),
    ChatMessage(sender: 'other', message: 'Great job! You’re improving with every practice.'),
    ChatMessage(sender: 'user', message: 'Thank you! This is fun.'),
    ChatMessage(sender: 'other', message: 'I’m glad you’re enjoying it! Keep practicing, and you’ll continue to improve.'),
    ChatMessage(sender: 'user', message: 'I will! Thanks for your help!'),
    ChatMessage(sender: 'other', message: 'You’re welcome! Keep up the great work, and feel free to reach out if you need more practice.'),
    ChatMessage(sender: 'user', message: 'I will. Have a great day!'),
    ChatMessage(sender: 'other', message: 'You too! Take care and keep practicing your English!')



  ]);

  void addMessage(String sender, String message) {
    state = [...state, ChatMessage(sender: sender, message: message)];
  }
}

// Create a provider for the ChatNotifier
final chatProvider = StateNotifierProvider<ChatNotifier, List<ChatMessage>>((ref) {
  return ChatNotifier();
});
