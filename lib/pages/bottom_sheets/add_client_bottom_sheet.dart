import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/client_hooks.dart';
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
    var addClientState = useAddClientState();

    return BottomSheetBase(
      height: 338 + MediaQuery.of(context).padding.bottom,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Text('this is the add client sheet'),
            TextField(controller: addClientState.nameTextController),
            SizedBox(height: 24),
            InkWell(
              onTap: addClientState.canAdd ? addClientState.add : null,
              child: Container(
                color: addClientState.canAdd ? Colors.red : Colors.grey,
                child: Text('create client'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
