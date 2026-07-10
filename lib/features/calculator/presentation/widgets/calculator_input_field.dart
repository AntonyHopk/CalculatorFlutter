import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalculatorInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool readOnly;

  const CalculatorInputField({
    required this.controller,
    required this.label,
    this.readOnly = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        label: Text(label),
        border: const OutlineInputBorder(),
      ),
    );
  }
}
