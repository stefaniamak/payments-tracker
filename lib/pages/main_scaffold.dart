import 'package:flutter/material.dart';

class MainScaffold extends StatelessWidget {
  static const id = 'mainScaffold';

  const MainScaffold({Key? key, required this.child}) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
    );
  }
}
