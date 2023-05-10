import 'package:flutter/material.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';

class KitPage extends StatelessWidget {
  const KitPage({
    Key? key,
    required this.title,
    required this.body,
    this.titleTrailing,
  }) : super(key: key);

  final String title;
  final Widget? titleTrailing;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                    color: PaymiColors.secondary,
                    fontSize: 24,
                    fontWeight: FontWeight.w500),
              ),
              if (titleTrailing != null) titleTrailing!
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: body,
          ),
        ),
      ],
    );
  }
}
