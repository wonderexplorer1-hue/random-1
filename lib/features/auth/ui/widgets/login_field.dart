import 'package:flutter/material.dart';

class LoginField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final Icon? prefixIcon;
  final Icon? suffixIcon;
  final Color borderColor; // Single border color
  final List<Color> gradientColors; // Add gradient colors
  final Color hintColor; // Add hint color

  LoginField({
    required this.hintText,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.borderColor = Colors.grey,  // Default border color if not specified
    this.gradientColors = const [Colors.blue, Colors.purple], // Default gradient
    this.hintColor = Colors.grey,  // Default hint color
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,  // Apply gradient to the border
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: hintColor), // Apply hint color here
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          fillColor: Colors.white,
          filled: true, // Allow background to be filled
          border: InputBorder.none,  // Remove the default border
        ),
      ),
    );
  }
}
