import 'package:flutter/material.dart';
import 'package:student_info_app/core/constants/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: .circle,
        color: AppColors.white.withValues(alpha: 0.7),
      ),
      child: Icon(Icons.school_sharp, color: AppColors.blue),
    );
  }
}
