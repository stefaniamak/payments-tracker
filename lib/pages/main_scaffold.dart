import 'package:flutter/material.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/pages/hud/paymi_bottom_nav_bar.dart';
import 'package:payments_tracker/ui_kit/headers/kit_header.dart';

class MainScaffold extends StatelessWidget {
  static const id = 'mainScaffold';

  const MainScaffold({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaymiColors.primary,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: const PaymiBottomNavBar(),
      body: Column(
        children: [
          const KitHeader(),
          Expanded(child: child),
        ],
      ),
    );
  }
}
