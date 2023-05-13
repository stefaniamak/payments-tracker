import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/data/hooks/account_hooks.dart';
import 'package:payments_tracker/ui_kit/buttons/kit_add_button.dart';
import 'package:payments_tracker/ui_kit/headers/kit_header.dart';
import 'package:payments_tracker/ui_kit/inputs/kit_text_field.dart';
import 'package:payments_tracker/ui_kit/kit_page.dart';

class LoginPage extends HookWidget {
  static const id = 'login';

  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final UseActivateAccountState activateAccountState = useLoginState();

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: KitPage(
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const KitHeader(hasSettingsButton: false),
                  Text(
                    'login / sign-up',
                    style: TextStyle(
                      color: PaymiColors.secondary,
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  KitTextField(
                    textEditingController:
                        activateAccountState.emailTextController,
                    label: 'email',
                  ),
                  KitTextField(
                    textEditingController:
                        activateAccountState.passwordTextController,
                    label: 'password',
                    hideField: true,
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      KitButton(
                        label: 'login',
                        onTap: () {
                          activateAccountState.login();
                        },
                      ),
                      SizedBox(width: 4),
                      KitButton(
                        label: 'sign-up',
                        onTap: () {
                          activateAccountState.createAccount();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
