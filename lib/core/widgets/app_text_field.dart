import 'package:flutter/material.dart';
import 'package:student_info_app/core/constants/app_colors.dart';
import 'package:student_info_app/core/constants/app_radius.dart';
import 'package:student_info_app/core/constants/app_sizes.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.hint = '',
    this.icon,
    this.controller,
    this.keyboardType,
  });

  final String? hint;
  final IconData? icon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hint: Text(hint!),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: AppColors.white, width: AppSizes.xsm),
        ),
        // filled: true,
        // fillColor: AppColors.grey,
        prefixIcon: Icon(icon, size: 32, color: AppColors.grey),
        suffixIcon: (controller != null && controller!.text.isNotEmpty)
            ? IconButton(
                icon: Icon(Icons.clear),
                onPressed: () => controller!.clear(),
              )
            : SizedBox(),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: AppColors.blue, width: AppSizes.xsm),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: AppColors.red, width: AppSizes.xsm),
        ),
      ),
    );
  }
}
