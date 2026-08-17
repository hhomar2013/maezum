import 'package:flutter/material.dart';

class CustomInputText extends StatelessWidget {
  final InputDecoration decoration;
  final bool? obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? textType;

  const CustomInputText({
    super.key,
    required this.decoration,
    this.obscureText,
    required this.controller,
    this.validator,
    this.textType
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText ?? false,
      decoration: decoration,
      validator: validator,
      keyboardType: textType,
    );
  }
}

