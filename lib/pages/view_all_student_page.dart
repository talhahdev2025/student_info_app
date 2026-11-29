import 'package:flutter/material.dart';

class ViewAllStudentPage extends StatelessWidget {
  const ViewAllStudentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [Icon(Icons.sort)]),
      body: Center(
        child: Column(
          children: [
            Text('this is View all student page'),
          ],
        ),
      ),
    );
  }
}
