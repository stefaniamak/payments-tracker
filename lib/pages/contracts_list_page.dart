import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/data/models/client.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_contract_bottom_sheet.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/contract_page.dart';

class ContractsListPage extends HookWidget {
  static const id = 'contracts';
  final Client client;

  const ContractsListPage({Key? key, required this.client}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var appUser = useAppAuthUser();
    return Scaffold(
      body: appUser?.uid == null
          ? Text('loading')
          : StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('contracts')
                  .where('appUserId', isEqualTo: appUser!.uid)
                  .where('clientId', isEqualTo: client.id)
                  .snapshots(),
              builder: (context, snap) {
                print('snap contracts: ${snap.data?.docs.length}');

                List<Contract> myList = [];

                if (snap.hasData) {
                  myList.addAll(
                      snap.data!.docs.map((d) => Contract.fromJson(d.data())!));
                }

                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        AddContractBottomSheet.show(context, client);
                      },
                      child: Container(
                        height: 50,
                        color: Colors.red,
                        child: Text('add contract'),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemBuilder: (context, i) {
                          Contract contract = myList[i];
                          return InkWell(
                            onTap: () {
                              context.push(
                                '/${ClientsPage.id}/${ContractsListPage.id}/${ContractPage.id}',
                                extra: contract,
                              );
                            },
                            child: Container(
                              height: 50,
                              color: Colors.grey,
                              child: Text(contract.title!),
                            ),
                          );
                        },
                        itemCount: myList.length,
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
