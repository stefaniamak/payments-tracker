import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/login_page.dart';
import 'package:payments_tracker/pages/main_scaffold.dart';
import 'package:payments_tracker/pages/overview_page.dart';
import 'package:payments_tracker/pages/settings_page.dart';
import 'package:provider/provider.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createRouter() {
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/${ClientsPage.id}',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => Provider.value(
          value: state,
          child: MainScaffold(child: child),
        ),
        routes: [
          GoRoute(
            path: '/${ClientsPage.id}',
            pageBuilder: (context, state) {
              return MaterialPage(
                key: state.pageKey,
                child: const ClientsPage(),
              );
            },
          ),
          GoRoute(
            path: OverviewPage.id,
            pageBuilder: (context, state) {
              return MaterialPage(
                key: state.pageKey,
                child: const OverviewPage(),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/${LoginPage.id}',
        pageBuilder: (context, state) {
          return MaterialPage(
            child: const LoginPage(),
          );
        },
      ),
      GoRoute(
        path: '/${SettingsPage.id}',
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) {
          return const MaterialPage(
            child: SettingsPage(),
          );
        },
      ),
    ],
  );

  return router;
}
