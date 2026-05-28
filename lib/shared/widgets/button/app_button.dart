import 'package:flutter/material.dart';
import 'package:simple_todo/core/constants/app_colors.dart';

class AppButton extends StatelessWidget {
  final String text;
  const AppButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
      child: Text(
        text,
        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight(600)),
      ),
    );
  }
}
