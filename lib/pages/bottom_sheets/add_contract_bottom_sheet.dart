import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/contract_hooks.dart';
import 'package:payments_tracker/data/models/client.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/add_bottom_sheet.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';
import 'package:payments_tracker/ui_kit/inputs/kit_text_field.dart';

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
    var addContractState = useAddContractState(client);
    return AddBottomSheet(
      objectName: 'Contract',
      addState: addContractState,
      insertProperties: [
        KitTextField(
          textEditingController: addContractState.titleTextController,
          label: 'title',
          hintText: 'e.g. \'Giannis 3rd Grade Math\'',
        ),
      ],
      sheetHeight: 170,
    );
  }
}
