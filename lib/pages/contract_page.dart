import 'package:flutter/material.dart';
import 'package:payments_tracker/data/models/contract.dart';

class ContractPage extends StatelessWidget {
  static const String id = 'contract';
  final Contract contract;

  const ContractPage({Key? key, required this.contract}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(
        'contract.lessons?.first.startingTime: ${contract.lessons?.first.startingTime}');
    print('contract.payments?.first.id: ${contract.payments?.first.id}');

    return Scaffold(
      body: Text('Contract title: ${contract.title}'),
    );
  }
}
