import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/transaction_hooks.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/add_bottom_sheet.dart';
import 'package:payments_tracker/ui_kit/bottom_sheets/bottom_sheet_base.dart';
import 'package:payments_tracker/ui_kit/inputs/kit_text_field.dart';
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

    return AddBottomSheet(
      objectName: 'Lesson',
      addState: addLessonState,
      insertProperties: [
        KitTextField(
          textEditingController: addLessonState.titleTextController,
          label: 'title',
          hintText: 'e.g. \'Studied FOR loops.\'',
        ),
        KitTextField(
          textEditingController: addLessonState.lessonHoursTextController,
          label: 'planned lesson duration (in HOURS)',
          hintText: 'e.g. \'2\'',
        ),
        KitTextField(
          textEditingController: addLessonState.hourlyRateTextController,
          label: 'hourly rate (in EUROS)',
          hintText: 'e.g. \'10\'',
        ),
        Row(
          children: [
            DropDownButtonPicker(
              pickItemState: addLessonState.pickDateState.monthState,
            ),
            DropDownButtonPicker(
              pickItemState: addLessonState.pickDateState.dayState,
            ),
            DropDownButtonPicker(
              pickItemState: addLessonState.pickDateState.yearState,
            ),
          ],
        ),
        Row(
          children: [
            Text('started:'),
            SizedBox(width: 4),
            DropDownButtonPicker(
              pickItemState: addLessonState.pickStartingTimeState.hourState,
            ),
            Text(' : '),
            DropDownButtonPicker(
              pickItemState: addLessonState.pickStartingTimeState.minuteState,
            ),
            SizedBox(width: 24),
            Text('finished:'),
            SizedBox(width: 4),
            DropDownButtonPicker(
              pickItemState: addLessonState.pickEndingTimeState.hourState,
            ),
            Text(' : '),
            DropDownButtonPicker(
              pickItemState: addLessonState.pickEndingTimeState.minuteState,
            ),
          ],
        ),
      ],
      sheetHeight: 380,
    );
  }
}
