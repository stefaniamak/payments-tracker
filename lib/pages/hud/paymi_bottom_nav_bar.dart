import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/overview_page.dart';

class PaymiBottomNavBar extends StatelessWidget {
  const PaymiBottomNavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(
          sigmaX: 5.0,
          sigmaY: 5.0,
        ),
        child: Container(
          height: 50,
          width: 70,
          padding: const EdgeInsets.all(4),
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: PaymiColors.tertiary, //.withOpacity(0.5),
            borderRadius: const BorderRadius.all(Radius.circular(16)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: () => context.go('/${ClientsPage.id}'),
                child: Icon(Icons.accessibility),
              ),
              InkWell(
                onTap: () => context.go(OverviewPage.id),
                child: Icon(Icons.insert_chart_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
