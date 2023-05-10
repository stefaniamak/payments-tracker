import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/pages/hud/paymi_bottom_nav_bar.dart';
import 'package:payments_tracker/pages/settings_page.dart';

class MainScaffold extends StatelessWidget {
  static const id = 'mainScaffold';

  const MainScaffold({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: const PaymiBottomNavBar(),
      body: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top),
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 40),
                Text('Paymi'),
                InkWell(
                  onTap: () => context.push('/${SettingsPage.id}'),
                  child: SizedBox(
                    width: 40,
                    child: Icon(Icons.settings),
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
