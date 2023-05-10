import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/overview_page.dart';

class PaymiBottomNavBar extends StatelessWidget {
  const PaymiBottomNavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
