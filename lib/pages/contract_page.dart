import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:payments_tracker/data/helpers/date_time_helper.dart';
import 'package:payments_tracker/data/helpers/payments_helper.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';
import 'package:payments_tracker/data/models/transaction.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_lesson_bottom_sheet.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_payment_bottom_sheet.dart';
import 'package:payments_tracker/ui_kit/buttons/kit_add_button.dart';
import 'package:payments_tracker/ui_kit/headers/kit_sub_header.dart';
import 'package:payments_tracker/ui_kit/kit_page.dart';

import '../constants/paymi_colors.dart';

class ContractPage extends StatelessWidget {
  static const String id = 'contract';
  final Contract initialContract;

  const ContractPage({Key? key, required this.initialContract})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaymiColors.secondary,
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
              SubPageHeader(
                label: 'contracts',
                textIconColor: PaymiColors.white,
              ),
              Expanded(
                child: KitPage(
                  title: contract.title!,
                  titleColor: Colors.white,
                  body: Expanded(
                    child: Column(
                      children: [
                        Container(
                          height: 100,
                          child: Center(
                            child: Text(
                              '${PaymentsHelper.getRest(
                                [...?contract.lessons],
                                [...?contract.payments],
                              ).toStringAsFixed(2)} €',
                              style: TextStyle(
                                color: PaymiColors.white,
                                fontSize: 45,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemBuilder: (context, i) {
                              var transaction = transactions[i];
                              return TextBubble(transaction: transaction);
                            },
                            itemCount: transactions.length,
                          ),
                        ),
                      ],
                    ),
                  ),
                  titleTrailing: Row(
                    children: [
                      KitButton.add(
                        onTap: () {
                          AddLessonBottomSheet.show(context, contract);
                        },
                        label: 'lesson',
                      ),
                      SizedBox(width: 4),
                      KitButton.add(
                        onTap: () {
                          AddPaymentBottomSheet.show(context, contract);
                        },
                        label: 'payment',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class TextBubble extends StatelessWidget {
  const TextBubble({
    super.key,
    required this.transaction,
  });

  final AppTransaction transaction;

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = transaction is Lesson
        ? PaymiColors.primary
        : PaymiColors.secondaryHelper; //.withOpacity(0.5);

    var borderRadius = transaction is Lesson
        ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(16))
        : const BorderRadius.only(
            bottomLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16));

    var mainAxis =
        transaction is Lesson ? MainAxisAlignment.end : MainAxisAlignment.start;
    var crossAxis = transaction is Lesson
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;

    Widget content = transaction is Lesson
        ? buildLessonInfo(transaction as Lesson)
        : buildPaymentInfo(transaction as Payment);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: mainAxis,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (transaction is Payment)
            Icon(
              Icons.attach_money,
              color: PaymiColors.white,
            ),
          Column(
            crossAxisAlignment: crossAxis,
            children: [
              Text(
                transaction.getFormattedDate(),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
              SizedBox(height: 4),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: borderRadius,
                ),
                child: content,
              ),
            ],
          ),
          // if (transaction is Lesson)
          //   Icon(
          //     Icons.edit,
          //     color: PaymiColors.white,
          //   ),
        ],
      ),
    );
  }

  Widget buildLessonInfo(Lesson lesson) {
    var extraDuration = DateTimeHelper.getExtraDurationString(
        lesson.startingTime!, lesson.endingTime!, lesson.lessonHours!);
    return Column(
      children: [
        const Text('Lesson hours'),
        Text(
            '${DateTimeHelper.getFormattedTime(lesson.startingTime!)} - ${DateTimeHelper.getFormattedTime(lesson.endingTime!)}'),
        const SizedBox(height: 2),
        const Text('Lesson duration'),
        Row(
          children: [
            Text(
                DateTimeHelper.getFormattedDurationString(lesson.lessonHours!)),
            Text(extraDuration, style: TextStyle(color: Colors.red)),
          ],
        )
      ],
    );
  }

  Widget buildPaymentInfo(Payment payment) {
    return Text('Payed ${payment.amount} €');
  }
}
