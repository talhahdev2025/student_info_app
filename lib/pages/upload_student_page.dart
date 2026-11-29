import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:student_info_app/core/router/app_routes.dart';

class UploadStudentPage extends StatelessWidget {
  const UploadStudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('this is student upload page'),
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
