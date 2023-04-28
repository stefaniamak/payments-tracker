import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';

class SettingsPage extends HookWidget {
  static const id = 'settings';
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final User? user = useAppAuthUser();
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100),
          Text('settings page'),
          Text('user email: ${user?.email}'),
          InkWell(
            onTap: () async {
              // todo: logout user
              await FirebaseAuth.instance.signOut();
            },
            child: Container(
              color: Colors.red,
              child: Text('logout'),
            ),
          )
        ],
      ),
    );
  }
}
