import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/ui_kit/headers/kit_header.dart';

class SubPageHeader extends StatelessWidget {
  const SubPageHeader({
    super.key,
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return KitHeader(
      custom: InkWell(
        onTap: context.pop,
        child: Row(
          children: [
            const Icon(
              Icons.arrow_back_ios_new_outlined,
              size: 12,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
