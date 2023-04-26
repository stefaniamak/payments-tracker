import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  static const id = 'settings';
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100),
          Text('settings page'),
        ],
      ),
    );
  }
}
