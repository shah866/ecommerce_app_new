import 'package:flutter/material.dart';

class PriceField extends StatelessWidget {
  final TextEditingController controller;

  const PriceField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: const InputDecoration(labelText: 'Price'),
      keyboardType: TextInputType.number,
      validator: (val) {
        if (val == null || val.isEmpty) return 'Required';
        final parsed = int.tryParse(val);
        if (parsed == null) return 'Enter valid integer price';
        if (parsed < 0) return 'Price must be positive';
        if (parsed > 1000000) return 'Price too large';
        final pattern = RegExp(r'''[<>"']|(@|#|\(\))''');
        if (pattern.hasMatch(val)) return 'Contains invalid characters';
        return null;
      },
    );
  }
}
