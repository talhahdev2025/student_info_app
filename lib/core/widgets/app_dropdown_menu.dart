import 'package:flutter/material.dart';
import 'package:student_info_app/core/constants/app_colors.dart';
import 'package:student_info_app/core/constants/app_radius.dart';

class AppDropdownMenu extends StatefulWidget {
  const AppDropdownMenu({super.key});

  @override
  State<AppDropdownMenu> createState() => _AppDropdownMenuState();
}

class _AppDropdownMenuState extends State<AppDropdownMenu> {
  String? _selectedOption;
  final List<String> _options = ['F24', 'F25', 'F26'];
  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      width: double.infinity,
      initialSelection: _selectedOption,
      // label: Text('Class'),
      hintText: 'Class',
      leadingIcon: Icon(Icons.school_outlined, color: AppColors.grey, size: 32),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      dropdownMenuEntries: _options
          .map((item) => DropdownMenuEntry<String>(value: item, label: item))
          .toList(),
      onSelected: (value) {
        setState(() {
          _selectedOption = value;
        });
      },
    );
  }
}
