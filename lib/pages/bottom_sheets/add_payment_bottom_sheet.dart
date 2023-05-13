import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/transaction_hooks.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/add_bottom_sheet.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';
import 'package:payments_tracker/ui_kit/inputs/kit_text_field.dart';
import 'package:payments_tracker/ui_kit/pickers/drop_down_button_picker.dart';

class AddPaymentBottomSheet extends HookWidget {
  const AddPaymentBottomSheet({Key? key, required this.contract})
      : super(key: key);

  static show(BuildContext context, Contract contract) {
    BottomSheetBase.show(
      context: context,
      builder: (context) => AddPaymentBottomSheet(contract: contract),
    );
  }

  final Contract contract;

  @override
  Widget build(BuildContext context) {
    var addPaymentState = useAddPaymentState(contract);

    return AddBottomSheet(
      objectName: 'Payment',
      addState: addPaymentState,
      insertProperties: [
        KitTextField(
          textEditingController: addPaymentState.amountTextController,
          label: 'Amount (in EUROS)',
          hintText: 'e.g. \'20\'',
        ),
        Row(
          children: [
            DropDownButtonPicker(
              pickItemState: addPaymentState.pickDateState.monthState,
            ),
            DropDownButtonPicker(
              pickItemState: addPaymentState.pickDateState.dayState,
            ),
            DropDownButtonPicker(
              pickItemState: addPaymentState.pickDateState.yearState,
            ),
          ],
        ),
        Row(
          children: [
            DropDownButtonPicker(
              pickItemState: addPaymentState.pickPayDayTimeState.hourState,
            ),
            DropDownButtonPicker(
              pickItemState: addPaymentState.pickPayDayTimeState.minuteState,
            ),
          ],
        ),
      ],
      sheetHeight: 270,
    );
  }
}
