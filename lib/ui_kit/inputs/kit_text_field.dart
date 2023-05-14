import 'package:flutter/material.dart';

class KitTextField extends StatelessWidget {
  const KitTextField({
    super.key,
    required this.textEditingController,
    required this.label,
    this.hintText,
    this.hideField = false,
  });

  final TextEditingController textEditingController;
  final String? hintText;
  final String label;
  final bool hideField;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textEditingController,
      decoration: InputDecoration(
        hintText: hintText,
        label: Text(label),
        hintStyle: const TextStyle(fontSize: 14),
      ),
      obscureText: hideField,
      enableSuggestions: !hideField,
      autocorrect: !hideField,
      style: const TextStyle(fontSize: 14),
    );
  }
}
