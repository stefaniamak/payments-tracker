import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/overview_page.dart';
import 'package:payments_tracker/pages/settings_page.dart';

class MainScaffold extends StatelessWidget {
  static const id = 'mainScaffold';

  const MainScaffold({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        color: Colors.pink,
        height: 50,
        width: 70,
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
                Text('Payments Tracker'),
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
