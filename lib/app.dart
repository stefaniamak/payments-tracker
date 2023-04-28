import 'package:flutter/material.dart';
import 'package:payments_tracker/data/services/auth_service.dart';
import 'package:payments_tracker/router/initial_router.dart';
import 'package:provider/provider.dart';

class PaymentsTrackerApp extends StatelessWidget {
  const PaymentsTrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider.value(value: AuthService()),
      ],
      child: Builder(
        builder: (BuildContext context) {
          return const InitialRouter();
        },
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: const Text('starting app'),
      ),
    );
  }
}
