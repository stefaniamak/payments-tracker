import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/login_page.dart';
import 'package:payments_tracker/router/router.dart';

class InitialRouter extends HookWidget {
  const InitialRouter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final router = useMemoized(() => createRouter());
    final User? useAuthUser = useAppAuthUser();

    useEffect(() {
      // todo: check authentication?
      if (useAuthUser == null) {
        router.go('/${LoginPage.id}');
      } else {
        router.go('/${ClientsPage.id}');
      }
    });

    return MaterialApp.router(
      routerConfig: router,
    );
  }
}
