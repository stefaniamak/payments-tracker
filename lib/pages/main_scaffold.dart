import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/pages/clients_list_page.dart';
import 'package:payments_tracker/pages/overview_page.dart';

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
              onTap: () => context.go('/${ClientsListPage.id}'),
              child: Icon(Icons.accessibility),
            ),
            InkWell(
                onTap: () => context.go(OverviewPage.id),
                child: Icon(Icons.insert_chart_outlined)),
          ],
        ),
      ),
      body: child,
    );
  }
}
