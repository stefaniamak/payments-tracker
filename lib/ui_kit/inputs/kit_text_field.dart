import 'package:flutter/material.dart';

class KitTextField extends StatelessWidget {
  const KitTextField({
    super.key,
    required this.textEditingController,
    required this.label,
    this.hintText,
  });

  final TextEditingController textEditingController;
  final String? hintText;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textEditingController,
      decoration: InputDecoration(
        hintText: hintText,
        label: Text(label),
        hintStyle: const TextStyle(fontSize: 14),
      ),
      style: const TextStyle(fontSize: 14),
    );
  }
}
