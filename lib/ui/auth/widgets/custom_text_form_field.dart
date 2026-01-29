import 'package:flutter/material.dart';

typedef Validator = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final Validator validator;
  final bool? obscureText;
  final IconData? prefixIcon;
  final String? labelText;
  final IconData? suffixIcon;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.validator,
    this.obscureText,
    this.prefixIcon,
    required this.labelText,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
        labelText: labelText,
      ),
    );
  }
}
