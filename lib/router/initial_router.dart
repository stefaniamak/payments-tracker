import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/pages/clients_list_page.dart';
import 'package:payments_tracker/router/router.dart';

class InitialRouter extends HookWidget {
  const InitialRouter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final router = useMemoized(() => createRouter());

    useEffect(() {
      // todo: check authentication?
      router.go('/${ClientsListPage.id}');
    });

    return MaterialApp.router(
      routerConfig: router,
    );
  }
}
