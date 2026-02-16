import 'package:flutter/material.dart';

typedef Validator = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final Validator? validator;
  final bool? obscureText;
  final IconData? prefixIcon;
  final String? labelText;
  final IconData? suffixIcon;
  final int? maxLines;

  const CustomTextFormField({
    super.key,
    required this.controller,
    this.validator,
    this.obscureText,
    this.prefixIcon,
    required this.labelText,
    this.suffixIcon,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: obscureText ?? false,
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
        labelText: labelText,
        alignLabelWithHint: true,
      ),
    );
  }
}
