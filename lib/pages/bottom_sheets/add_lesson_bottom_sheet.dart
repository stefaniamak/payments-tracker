import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/picker_hooks.dart';
import 'package:payments_tracker/data/hooks/transaction_hooks.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/add_bottom_sheet.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';
import 'package:payments_tracker/ui_kit/pickers/drop_down_button_picker.dart';

class AddLessonBottomSheet extends HookWidget {
  const AddLessonBottomSheet({Key? key, required this.contract})
      : super(key: key);

  static show(BuildContext context, Contract contract) {
    BottomSheetBase.show(
      context: context,
      builder: (context) => AddLessonBottomSheet(contract: contract),
    );
  }

  final Contract contract;

  @override
  Widget build(BuildContext context) {
    var addLessonState = useAddLessonState(contract);
    var pickDateState = usePickDateState();
    var pickTimeState = usePickTimeState();

    return AddBottomSheet(
      objectName: 'Lesson',
      addState: addLessonState,
      insertProperties: [
        TextField(controller: addLessonState.titleTextController),
        Row(
          children: [
            DropDownButtonPicker(pickItemState: pickDateState.monthState),
            DropDownButtonPicker(pickItemState: pickDateState.dayState),
          ],
        ),
        Row(
          children: [
            DropDownButtonPicker(pickItemState: pickTimeState.hourState),
            DropDownButtonPicker(pickItemState: pickTimeState.minuteState),
          ],
        ),
      ],
      sheetHeight: 350,
    );
  }
}
