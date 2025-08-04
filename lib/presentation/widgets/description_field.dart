import 'package:flutter/material.dart';

class DescriptionField extends StatelessWidget {
  final TextEditingController controller;

  const DescriptionField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: const InputDecoration(labelText: 'Description'),
      validator: (val) {
        if (val == null || val.isEmpty) return 'Required';
        if (val.length < 10) return 'Description too short';
        final pattern = RegExp(r'''[<>"']|(@|#|\(\))''');
        if (pattern.hasMatch(val)) return 'Contains invalid characters';
        return null;
      },
    );
  }
}
