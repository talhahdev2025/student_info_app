import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:student_info_app/core/router/app_routes.dart';
import 'package:student_info_app/core/theme/app_text_style.dart';
import 'package:student_info_app/core/widgets/app_dropdown_menu.dart';
import 'package:student_info_app/core/widgets/app_logo.dart';
import 'package:student_info_app/core/widgets/app_text_field.dart';

class UploadStudentPage extends StatefulWidget {
  const UploadStudentPage({
    super.key,
    this.nameController,
    this.emailController,
    this.phoneController,
    this.classController,
  });
  final TextEditingController? nameController;
  final TextEditingController? emailController;
  final TextEditingController? phoneController;
  final TextEditingController? classController;

  @override
  State<UploadStudentPage> createState() => _UploadStudentPageState();
}

class _UploadStudentPageState extends State<UploadStudentPage> {
  @override
  void initState() {
    super.initState();
    widget.nameController ?? TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            AppLogo(),
            Text('Stuent Information', style: AppTextStyle.headlineLarge),
            AppTextField(
              controller: widget.nameController,
              hint: 'Name',
              icon: Icons.person_2_outlined,
            ),
            AppTextField(
              controller: widget.emailController,
              hint: 'Email',
              icon: Icons.email_outlined,
            ),
            AppTextField(
              controller: widget.phoneController,
              hint: 'Phone',
              icon: Icons.phone_outlined,
            ),
            AppDropdownMenu(),
            ElevatedButton(onPressed: () => {}, child: Text('upload Student')),
            ElevatedButton(
              onPressed: () => context.push(AppRoutes.viewAllStudentPagePath),
              child: Text('View All Students'),
            ),
          ],
        ),
      ),
    );
  }
}
