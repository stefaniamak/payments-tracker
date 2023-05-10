import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/gen/assets.gen.dart';
import 'package:payments_tracker/pages/hud/paymi_bottom_nav_bar.dart';
import 'package:payments_tracker/pages/settings_page.dart';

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
          Container(
            height: 70,
            padding: EdgeInsets.only(
              left: 8,
              right: 8,
              top: MediaQuery.of(context).padding.top,
            ),
            color: PaymiColors.primary,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 40),
                Row(
                  children: [
                    Assets.images.branding.logoTransparent.image(),
                    // Text('Paymi'),
                  ],
                ),
                InkWell(
                  onTap: () => context.push('/${SettingsPage.id}'),
                  child: SizedBox(
                    width: 40,
                    child: Icon(
                      Icons.settings,
                      color: PaymiColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
