import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../chat/ui/screen/chat_screen.dart';
import '../../home/ui/screens/task/task_screen.dart';
import '../../profile/ui/screen/profile_screen.dart';
import '../riverpod/parent_riverpod.dart';

class ParentScreen extends ConsumerWidget {
  const ParentScreen({super.key});

  final List<Widget> pages = const [
    TaskScreen(),
    ProfileScreen(),
    ChatScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(bottomNavProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
          border: Border(top: BorderSide(color: Colors.cyan, width: 2)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 25),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(3, (index) {
            final isSelected = selectedIndex == index;
            final icon =
                index == 0
                    ? Icons.circle
                    : index == 1
                    ? Icons.edit
                    : Icons.bar_chart;

            return GestureDetector(
              onTap: () => ref.read(bottomNavProvider.notifier).state = index,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                transform: Matrix4.translationValues(
                  0,
                  isSelected ? -40 : 0,
                  0,
                ),
                child:
                    index == 1
                        ? Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.white,
                            border: Border.all(
                              color:
                                  isSelected ? Colors.cyan : Colors.transparent,
                              width: 7,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            icon,
                            size: 28,
                            color: isSelected ? Colors.cyan : Colors.black,
                          ),
                        )
                        : Container(
                          padding:
                              index == 0
                                  ? EdgeInsets.all(20)
                                  : EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.white,
                            border: Border.all(
                              color:
                                  isSelected ? Colors.cyan : Colors.transparent,
                              width: 7,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child:
                              index == 0
                                  ? SizedBox.shrink()
                                  : Icon(
                                    icon,
                                    size: 28,
                                    color:
                                        isSelected ? Colors.cyan : Colors.black,
                                  ),
                        ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
