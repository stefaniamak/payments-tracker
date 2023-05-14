import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/ui_kit/buttons/kit_add_button.dart';
import 'package:payments_tracker/ui_kit/headers/kit_sub_header.dart';
import 'package:payments_tracker/ui_kit/kit_page.dart';

class SettingsPage extends HookWidget {
  static const id = 'settings';
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final User? user = useAppAuthUser();
    return Scaffold(
      body: Column(
        children: [
          SubPageHeader(
            label: 'home',
            textIconColor: PaymiColors.black,
          ),
          Expanded(
            child: KitPage(
              title: '*settings*',
              titleColor: PaymiColors.black,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text('You are ${user?.email}.'),
                  const SizedBox(height: 8),
                  const Text('Designed and developed by Stefania Mak.'),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom + 16,
                      top: 16,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        KitButton(
                          onTap: () async {
                            await FirebaseAuth.instance.signOut();
                          },
                          label: 'logout',
                          icon: Icons.logout_rounded,
                        ),
                      ],
                    ),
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
