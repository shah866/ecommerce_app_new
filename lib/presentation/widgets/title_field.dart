import 'package:flutter/material.dart';

class TitleField extends StatelessWidget {
  final TextEditingController controller;

  const TitleField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: const InputDecoration(labelText: 'Title'),
      validator: (val) {
        if (val == null || val.isEmpty) return 'Required';
        if (val.length < 3) return 'Title too short';
        if (val.length > 50) return 'Title too long';
        final pattern = RegExp(r'''[<>"']|(@|#|\(\))''');
        if (pattern.hasMatch(val)) return 'Contains invalid characters';
        return null;
      },
    );
  }
}
