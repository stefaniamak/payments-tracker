import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';

class AddLessonBottomSheet extends HookWidget {
  const AddLessonBottomSheet({Key? key, required this.contract})
      : super(key: key);

  static show(BuildContext context, Contract contract) {
    BottomSheetBase.show(
      context: context,
      builder: (context) => AddLessonBottomSheet(contract: contract),
    );
  }

  final Contract contract;

  @override
  Widget build(BuildContext context) {
    var appUser = useAppAuthUser();

    if (appUser == null) return Text('loading');

    return BottomSheetBase(
      height: 338 + MediaQuery.of(context).padding.bottom,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Text('this is the lesson bottom sheet'),
            TextField(),
            SizedBox(height: 24),
            InkWell(
              onTap: () {
                // todo: create new contract to database
                FirebaseFirestore.instance
                    .collection('contracts')
                    .doc(contract.id)
                    .update(
                  {
                    'lessons': FieldValue.arrayUnion(
                      [
                        {
                          'id': '${contract.id}_${Timestamp.now()}',
                          'lessonHours': 2,
                          'timestamp': Timestamp.now(),
                        }
                      ],
                    )
                  },
                );
              },
              child: Container(
                color: Colors.red,
                child: Text('create lesson'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
