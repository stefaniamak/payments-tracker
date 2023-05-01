import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/data/models/client.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';

class AddContractBottomSheet extends HookWidget {
  const AddContractBottomSheet({Key? key, required this.client})
      : super(key: key);

  static show(BuildContext context, Client client) {
    BottomSheetBase.show(
      context: context,
      builder: (context) => AddContractBottomSheet(client: client),
    );
  }

  final Client client;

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
            Text('this is the bottom sheet'),
            TextField(),
            SizedBox(height: 24),
            InkWell(
              onTap: () {
                // todo: create new contract to database
                FirebaseFirestore.instance.collection('contracts').add({
                  'appUserId': appUser.uid,
                  'clientId': client.id,
                  'title': 'Contract title',
                  'type': 'private-lessons',
                }).then((value) {
                  print("value: ${value.id}");
                  FirebaseFirestore.instance
                      .collection('contracts')
                      .doc(value.id)
                      .update({
                    "id": value.id,
                  });
                });
              },
              child: Container(
                color: Colors.red,
                child: Text('create contract'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
