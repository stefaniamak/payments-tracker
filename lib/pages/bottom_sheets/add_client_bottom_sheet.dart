import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/pages/bottom_sheets/bottom_sheet_base.dart';

class AddClientBottomSheet extends HookWidget {
  const AddClientBottomSheet({Key? key}) : super(key: key);

  static show(BuildContext context) {
    BottomSheetBase.show(
      context: context,
      builder: (context) => AddClientBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    var appUser = useAppAuthUser();

    if (appUser == null) return Text('loading client page');

    return BottomSheetBase(
      height: 338 + MediaQuery.of(context).padding.bottom,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Text('this is the bottom sheet'),
            TextField(),
            SizedBox(height: 24),
            InkWell(
              onTap: () {
                // todo: create new client to database
                FirebaseFirestore.instance.collection('clients').add({
                  'name': 'Maria',
                  'creatorId': appUser.uid,
                }).then((value) {
                  print("value: ${value.id}");
                  FirebaseFirestore.instance
                      .collection('clients')
                      .doc(value.id)
                      .update({
                    "id": value.id,
                  });
                });
              },
              child: Container(
                color: Colors.red,
                child: Text('create client'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
