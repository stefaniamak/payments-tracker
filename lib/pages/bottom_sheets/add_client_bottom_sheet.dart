import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/client_hooks.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/add_bottom_sheet.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';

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
    var addClientState = useAddClientState();
    return AddBottomSheet(
      objectName: 'Client',
      addState: addClientState,
      insertProperties: [
        TextField(controller: addClientState.nameTextController),
      ],
      sheetHeight: 150,
    );
  }
}
