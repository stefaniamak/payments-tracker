import 'package:flutter/material.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';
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

    return Scaffold(
      body: Column(
        children: [
          Text('Contract title: ${contract.title}'),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, i) {
                Lesson lesson = contract.lessons![i];
                return Container(
                  height: 50,
                  color: Colors.grey,
                  child: Text(lesson.startingTime.toString()),
                );
              },
              itemCount: (contract.lessons?.length ?? 0),
            ),
          ),
          InkWell(
            onTap: () {
              AddLessonBottomSheet.show(context, contract);
            },
            child: Text('add lesson'),
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, i) {
                Payment payment = contract.payments![i];
                return InkWell(
                  onTap: () {},
                  child: Container(
                    height: 50,
                    color: Colors.grey,
                    child: Text(payment.payDate.toString()),
                  ),
                );
              },
              itemCount: (contract.payments?.length ?? 0),
            ),
          ),
        ],
      ),
    );
  }
}
