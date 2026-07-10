import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'app_text_field.dart';

class AppPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;

  const AppPasswordField({
    super.key,
    required this.controller,
    required this.hint,
  });

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: widget.controller,
      hint: widget.hint,
      obscureText: _obscure,
      validator: (v) => v == null || v.isEmpty ? 'Password is required' : null,
      suffixIcon: IconButton(
        icon: Icon(
          _obscure ? Icons.visibility_off : Icons.visibility,
          color: AppColors.icon,
        ),
        onPressed: () {
          setState(() => _obscure = !_obscure);
        },
      ),
    );
  }
}
