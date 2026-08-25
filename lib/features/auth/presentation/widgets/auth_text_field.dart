import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class AuthTextField extends StatelessWidget {
  final String label;
  final bool password;
  final TextEditingController? controller;


  const AuthTextField({
    super.key,
    required this.label,
    this.password = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: password,

      decoration: InputDecoration(
        labelText: label,

        labelStyle: const TextStyle(
          color: AppColors.grey,
        ),

        border: const OutlineInputBorder(),

        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}