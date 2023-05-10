import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_client_bottom_sheet.dart';
import 'package:payments_tracker/pages/contracts_list_page.dart';
import 'package:payments_tracker/router/router.dart';
import 'package:payments_tracker/ui_kit/buttons/kit_add_button.dart';
import 'package:payments_tracker/ui_kit/list_items/kit_list_item.dart';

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
          .snapshots(),
      builder: (context, snap) {
        print('snap: ${snap.data?.docs.length}');

        List<Client> myList = [];

        if (snap.hasData) {
          myList.addAll(snap.data!.docs.map((d) => Client.fromJson(d.data())!));
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '*clients*',
                    style: TextStyle(
                        color: PaymiColors.secondary,
                        fontSize: 24,
                        fontWeight: FontWeight.w500),
                  ),
                  KitButton.add(
                    onTap: () {
                      AddClientBottomSheet.show(
                        rootNavigatorKey.currentContext!,
                      );
                    },
                    label: 'Add client',
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: GridView.builder(
                  itemBuilder: (context, i) {
                    Client client = myList[i];
                    return KitListItem(
                      onTap: () {
                        context.push(
                          '/${ClientsPage.id}/${ContractsListPage.id}',
                          extra: client,
                        );
                      },
                      label: client.name!,
                    );
                  },
                  itemCount: myList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
