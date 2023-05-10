import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/data/models/client.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/pages/bottom_sheets/add_contract_bottom_sheet.dart';
import 'package:payments_tracker/pages/clients_page.dart';
import 'package:payments_tracker/pages/contract_page.dart';
import 'package:payments_tracker/ui_kit/buttons/kit_add_button.dart';
import 'package:payments_tracker/ui_kit/headers/kit_sub_header.dart';
import 'package:payments_tracker/ui_kit/kit_page.dart';

class ContractsListPage extends HookWidget {
  static const id = 'contracts';
  final Client client;

  const ContractsListPage({Key? key, required this.client}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var appUser = useAppAuthUser();
    return Scaffold(
      backgroundColor: PaymiColors.primaryLight,
      body: Column(
        children: [
          if (appUser?.uid == null)
            Text('loading')
          else
            Expanded(
              child: Column(
                children: [
                  SubPageHeader(label: client.name!),
                  Expanded(
                    child: _buildItems(appUser),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  StreamBuilder<QuerySnapshot<Map<String, dynamic>>> _buildItems(
      User? appUser) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('contracts')
          .where('appUserId', isEqualTo: appUser!.uid)
          .where('clientId', isEqualTo: client.id)
          .snapshots(),
      builder: (context, snap) {
        print('snap contracts: ${snap.data?.docs.length}');

        List<Contract> myList = [];

        if (snap.hasData) {
          myList
              .addAll(snap.data!.docs.map((d) => Contract.fromJson(d.data())!));
        }

        return KitPage(
          title: '*contracts*',
          titleTrailing: KitButton.add(
            onTap: () {
              AddContractBottomSheet.show(context, client);
            },
            label: 'Add contract',
          ),
          body: ListView.builder(
            itemBuilder: (context, i) {
              Contract contract = myList[i];
              return InkWell(
                onTap: () {
                  context.push(
                    '/${ClientsPage.id}/${ContractsListPage.id}/${ContractPage.id}',
                    extra: contract,
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 65,
                      decoration: BoxDecoration(
                        color: PaymiColors.white,
                        border: Border.all(color: PaymiColors.secondary),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          bottomLeft: Radius.circular(16),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        Icons.newspaper,
                        color: PaymiColors.secondary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Container(
                        height: 65,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 4,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: PaymiColors.secondary,
                          borderRadius: const BorderRadius.only(
                            // bottomLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                        ),
                        child: Center(
                          child: Row(
                            children: [
                              Text(
                                contract.title!,
                                style: TextStyle(
                                  color: PaymiColors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            itemCount: myList.length,
          ),
        );
      },
    );
  }
}
