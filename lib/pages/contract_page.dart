import 'package:flutter/material.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';
import 'package:payments_tracker/data/models/transaction.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_lesson_bottom_sheet.dart';

class ContractPage extends StatelessWidget {
  static const String id = 'contract';
  final Contract contract;

  const ContractPage({Key? key, required this.contract}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(
        'contract.lessons?.first.startingTime: ${contract.lessons?.first.startingTime}');
    print('contract.payments?.first.id: ${contract.payments?.first.id}');

    List<Transaction> transactions = [
      ...?contract.lessons,
      ...?contract.payments
    ];

    transactions.sort((a, b) {
      return (b is Payment ? b.payDate : (b as Lesson).startingTime)!
          .compareTo((a is Payment ? a.payDate : (a as Lesson).startingTime)!);
    });

    return Scaffold(
      body: Column(
        children: [
          Text('Contract title: ${contract.title}'),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, i) {
                var transaction = transactions[i];
                return Container(
                  height: 50,
                  color: transaction is Lesson ? Colors.orange : Colors.grey,
                  child: Text((transaction is Lesson
                          ? transaction.startingTime
                          : (transaction as Payment).payDate)
                      .toString()),
                );
              },
              itemCount: transactions.length,
            ),
          ),
          InkWell(
            onTap: () {
              AddLessonBottomSheet.show(context, contract);
            },
            child: Text('add lesson'),
          ),
        ],
      ),
    );
  }
}
