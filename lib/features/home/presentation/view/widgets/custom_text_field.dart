import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    this.onChanged,
    this.textInputType,
  });
  final String hintText;
  final bool obscureText;
  final Function(String)? onChanged;
  final TextInputType? textInputType;
  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      onChanged: onChanged,
      keyboardType: textInputType,
      decoration: InputDecoration(
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
