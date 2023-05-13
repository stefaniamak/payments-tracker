import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';
import 'package:payments_tracker/ui_kit/buttons/kit_add_button.dart';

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
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24),
                Text(
                  'Add $objectName',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 24,
                  width: 24,
                  child: InkWell(
                    onTap: context.pop,
                    child: const Icon(Icons.close, size: 18),
                  ),
                ),
              ],
            ),
            const Divider(),
            ...?insertProperties,
            const Spacer(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                KitButton(
                  onTap: addState.canAdd ? addState.add : null,
                  label: 'submit',
                ),
              ],
            ),
            SizedBox(height: 8 + MediaQuery.of(context).padding.bottom),
          ],
        ),
      ),
    );
  }
}
