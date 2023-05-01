import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';

class AddBottomSheet extends HookWidget {
  final String? objectName;
  final double sheetHeight;

  final AddState addState;
  final List<Widget>? insertProperties;

  const AddBottomSheet(
      {Key? key,
      required this.addState,
      this.insertProperties,
      this.objectName,
      this.sheetHeight = 338})
      : super(key: key);

  static show(
      BuildContext context, AddState addState, List<Widget> insertProperties) {
    BottomSheetBase.show(
        context: context,
        builder: (context) => AddBottomSheet(
            addState: addState, insertProperties: insertProperties));
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetBase(
      height: sheetHeight + MediaQuery.of(context).padding.bottom,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Text('Add $objectName'),
            ...?insertProperties,
            const SizedBox(height: 24),
            InkWell(
              onTap: addState.canAdd ? addState.add : null,
              child: Container(
                color: addState.canAdd ? Colors.red : Colors.grey,
                child: const Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
