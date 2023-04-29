import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';

import '../data/models/client.dart';

class ClientsPage extends HookWidget {
  static const id = 'clients';

  const ClientsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var appUser = useAppAuthUser();
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('clients')
          .where('creatorId', isEqualTo: appUser!.uid)
          .get()
          .asStream(),
      builder: (context, snap) {
        print('snap: ${snap.data?.docs.length}');

        List<Client> myList = [];

        if (snap.hasData) {
          myList.addAll(snap.data!.docs.map((d) => Client.fromJson(d.data())!));
        }

        return ListView.builder(
          itemBuilder: (context, i) {
            return Container(
              child: Text(myList[i].name!),
            );
          },
          itemCount: myList.length,
        );
      },
    );
  }
}
