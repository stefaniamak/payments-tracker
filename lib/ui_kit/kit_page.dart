import 'package:flutter/material.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';

class KitPage extends StatelessWidget {
  const KitPage({
    Key? key,
    this.title,
    required this.body,
    this.titleTrailing,
    this.titleColor,
  }) : super(key: key);

  final String? title;
  final Widget? titleTrailing;
  final Widget body;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (title != null)
                Text(
                  title!,
                  style: TextStyle(
                      color: titleColor ?? PaymiColors.secondary,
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
