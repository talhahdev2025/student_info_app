import 'package:go_router/go_router.dart';
import 'package:student_info_app/core/router/app_routes.dart';
import 'package:student_info_app/pages/upload_student_page.dart';
import 'package:student_info_app/pages/view_all_student_page.dart';

final router = GoRouter(
  initialLocation: AppRoutes.uploadStudentPagePath,
  routes: [
    //Upload students page
    GoRoute(
      path: AppRoutes.uploadStudentPagePath,
      builder: (context, state) => UploadStudentPage(),
    ),
    // View all Students page
    GoRoute(
      path: AppRoutes.viewAllStudentPagePath,
      builder: (context, state) => ViewAllStudentPage(),
    ),
  ],
);
