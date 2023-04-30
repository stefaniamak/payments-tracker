import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_client_bottom_sheet.dart';
import 'package:payments_tracker/pages/contracts_list_page.dart';
import 'package:payments_tracker/router/router.dart';

import '../data/models/client.dart';

class ClientsPage extends HookWidget {
  static const id = 'clients';

  const ClientsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var appUser = useAppAuthUser();

    if (appUser == null) return Text('loading client page');

    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('clients')
          .where('creatorId', isEqualTo: appUser.uid)
          .get()
          .asStream(),
      builder: (context, snap) {
        print('snap: ${snap.data?.docs.length}');

        List<Client> myList = [];

        if (snap.hasData) {
          myList.addAll(snap.data!.docs.map((d) => Client.fromJson(d.data())!));
        }

        return Column(
          children: [
            InkWell(
              onTap: () {
                AddClientBottomSheet.show(rootNavigatorKey.currentContext!);
              },
              child: Container(
                height: 50,
                color: Colors.red,
                child: Center(child: Text('add client')),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, i) {
                  Client client = myList[i];
                  return InkWell(
                    onTap: () {
                      context.push(
                        '/${ClientsPage.id}/${ContractsListPage.id}',
                        extra: client,
                      );
                    },
                    child: Container(
                      height: 50,
                      color: Colors.grey,
                      child: Text(client.name!),
                    ),
                  );
                },
                itemCount: myList.length,
              ),
            ),
          ],
        );
      },
    );
  }
}
