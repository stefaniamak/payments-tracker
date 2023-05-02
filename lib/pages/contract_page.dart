import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/transaction.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_lesson_bottom_sheet.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_payment_bottom_sheet.dart';

class ContractPage extends StatelessWidget {
  static const String id = 'contract';
  final Contract initialContract;

  const ContractPage({Key? key, required this.initialContract})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('contracts')
              .where('id', isEqualTo: initialContract.id)
              .snapshots(),
          builder: (context, snap) {
            print('snap contracts: ${snap.data?.docs.length}');

            Contract contract = snap.hasData
                ? Contract.fromJson(snap.data!.docs.first.data())!
                : initialContract;

            List<AppTransaction> transactions = [
              ...?contract.lessons,
              ...?contract.payments
            ];

            transactions.sort((a, b) {
              return b.getDate().compareTo(a.getDate());
            });
            return Column(
              children: [
                Text('Contract title: ${contract.title}'),
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, i) {
                      var transaction = transactions[i];
                      return Container(
                        height: 50,
                        color:
                            transaction is Lesson ? Colors.orange : Colors.grey,
                        child: Text(transaction.getFormattedDate()),
                      );
                    },
                    itemCount: transactions.length,
                  ),
                ),
                InkWell(
                  onTap: () {
                    AddLessonBottomSheet.show(context, contract);
                  },
                  child: Container(
                      color: snap.hasData ? Colors.red : Colors.grey,
                      child: Text('add lesson')),
                ),
                InkWell(
                  onTap: () {
                    AddPaymentBottomSheet.show(context, contract);
                  },
                  child: Container(
                    color: snap.hasData ? Colors.red : Colors.grey,
                    child: Text('add payment'),
                  ),
                ),
              ],
            );
          }),
    );
  }
}
