import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/account_hooks.dart';

class LoginPage extends HookWidget {
  static const id = 'login';

  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final UseActivateAccountState activateAccountState = useLoginState();

    return Scaffold(
      body: Column(
        children: [
          Text('login page'),
          TextField(
            controller: activateAccountState.emailTextController,
          ),
          TextField(
            controller: activateAccountState.passwordTextController,
          ),
          InkWell(
            onTap: () {
              activateAccountState.login();
            },
            child: Container(color: Colors.red, child: Text('login')),
          ),
          InkWell(
            onTap: () {
              activateAccountState.createAccount();
            },
            child: Container(color: Colors.red, child: Text('createAccount')),
          ),
        ],
      ),
    );
  }
}
