import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:josuesos/features/chat/ui/widgets/chat_header.dart';

import '../../viewmodels/chat_provider.dart'; // For CupertinoIcons

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messages = ref.watch(chatProvider); // Watching the chat messages
    final TextEditingController _controller = TextEditingController();

    // Send Message Function
    void _sendMessage() {
      if (_controller.text.isEmpty) return;
      ref.read(chatProvider.notifier).addMessage('user', _controller.text);
      _controller.clear();
    }

    // Initial Message Bubble
    Widget _buildMessageBubble(String sender, String message) {
      bool isUser = sender == 'user';
      return Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(
            left: isUser ? 80.0 : 16.0, // Adjust padding for user messages
            right: isUser ? 16.0 : 80.0, // Adjust padding for other messages
            top: 8.0,
            bottom: 8.0,
          ),
          child: Row(
            children: [
              if (!isUser)
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.black, // Placeholder color
                    borderRadius: BorderRadius.circular(8),
                  ),
                  margin: const EdgeInsets.only(right: 8),
                  child: Center(
                    child: Image.asset(
                      'assets/images/apple.png', // Replace with your icon asset
                      width: 20,
                      height: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              // Message Bubble
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: isUser ? null : Colors.white, // No direct color if gradient
                    borderRadius: BorderRadius.circular(16),
                    gradient: isUser
                        ? const LinearGradient(
                      colors: [Color(0xFF2ED2DD), Color(0xFFFAFAFA)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    )
                        : null,
                    boxShadow: isUser
                        ? null
                        : [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: const Offset(0, 1), // changes position of shadow
                      ),
                    ],
                  ),

                  child: isUser
                      ? Text(
                    message,
                    style: const TextStyle(color: Colors.black, fontSize: 16),
                  )
                      : Text(
                    message,
                    style: const TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ChatHeader(),
      body: Padding(
        padding: EdgeInsets.only(bottom: 16.0), // Adjust the bottom padding as needed
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return _buildMessageBubble(
                    messages[index].sender,
                    messages[index].message,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Message...',
                        hintStyle: const TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Icon Button Row: Send button and photo icon
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Handle emoticon tap
                        },
                        child: const Icon(CupertinoIcons.smiley, color: Colors.grey, size: 28),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          // Handle gallery tap
                        },
                        child: const Icon(CupertinoIcons.photo, color: Colors.grey, size: 28),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _sendMessage,
                        child: const Icon(Icons.send, color: Colors.blue, size: 28),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h)
                ],
              ),
            ),
          ],
        ),
      ),
    );

  }
}
