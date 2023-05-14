import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/models/client.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/contract_page.dart';
import 'package:payments_tracker/pages/contracts_list_page.dart';
import 'package:payments_tracker/pages/login_page.dart';
import 'package:payments_tracker/pages/main_scaffold.dart';
import 'package:payments_tracker/pages/settings_page.dart';
import 'package:payments_tracker/pages/statistics_page.dart';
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
            routes: [
              GoRoute(
                path: ContractsListPage.id,
                parentNavigatorKey: rootNavigatorKey,
                builder: (context, state) {
                  Client client = state.extra as Client;
                  return ContractsListPage(client: client);
                },
                routes: [
                  GoRoute(
                    path: ContractPage.id,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) {
                      Contract contract = state.extra as Contract;
                      return ContractPage(initialContract: contract);
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: StatisticsPage.id,
            pageBuilder: (context, state) {
              return MaterialPage(
                key: state.pageKey,
                child: const StatisticsPage(),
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
