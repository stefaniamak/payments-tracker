import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/helpers/date_time_helper.dart';
import 'package:payments_tracker/data/hooks/picker_hooks.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';
import 'package:payments_tracker/data/models/contract.dart';

class AddLessonState extends AddState {
  final TextEditingController titleTextController;
  final TextEditingController lessonHoursTextController;
  final TextEditingController hourlyRateTextController;
  final PickDateState pickDateState;
  final PickTimeState pickStartingTimeState;
  final PickTimeState pickEndingTimeState;

  AddLessonState({
    required this.titleTextController,
    required this.lessonHoursTextController,
    required this.hourlyRateTextController,
    required this.pickDateState,
    required this.pickStartingTimeState,
    required this.pickEndingTimeState,
    required super.isLoading,
    required super.add,
    required super.canAdd,
  });
}

AddLessonState useAddLessonState(Contract contract) {
  var context = useContext();

  final isLoading$ = useState(false);
  final canAdd$ = useState(false);
  final titleTextEditingController = useTextEditingController();
  final lessonHoursTextController = useTextEditingController(text: '2');
  final hourlyRateTextController = useTextEditingController(text: '10');
  final pickDateState = usePickDateState();
  final pickStartingTimeState = usePickTimeState(2);
  final pickEndingTimeState = usePickTimeState();

  useMemoized(() => titleTextEditingController.addListener(
      () => canAdd$.value = titleTextEditingController.text != ''));

  final add = useCallback(() async {
    try {
      isLoading$.value = true;
      print(
          'titleTextEditingController.text: ${titleTextEditingController.text}');
      DateTime startingTime = DateTimeHelper.getDateTimeFromStates(
          pickDateState, pickStartingTimeState);
      DateTime endingTime = DateTimeHelper.getDateTimeFromStates(
          pickDateState, pickEndingTimeState);

      await FirebaseFirestore.instance
          .collection('contracts')
          .doc(contract.id)
          .update(
        {
          'lessons': FieldValue.arrayUnion(
            [
              {
                'id':
                    '${contract.id}_${Timestamp.now().microsecondsSinceEpoch}',
                'lessonHours': double.parse(lessonHoursTextController.text),
                'hourlyRate': double.parse(hourlyRateTextController.text),
                'title': titleTextEditingController.text,
                'createdAt': Timestamp.now(),
                'startingTime':
                    DateTimeHelper.getTimestampFromDateTime(startingTime),
                'endingTime':
                    DateTimeHelper.getTimestampFromDateTime(endingTime),
              }
            ],
          )
        },
      );

      isLoading$.value = false;
      // ignore: use_build_context_synchronously
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lesson created.')),
      );
    } catch (error) {
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to create lesson.')),
      );
    }
  }, [
    pickDateState,
    pickStartingTimeState,
    pickEndingTimeState,
    titleTextEditingController
  ]);

  return AddLessonState(
    titleTextController: titleTextEditingController,
    lessonHoursTextController: lessonHoursTextController,
    hourlyRateTextController: hourlyRateTextController,
    pickDateState: pickDateState,
    pickStartingTimeState: pickStartingTimeState,
    pickEndingTimeState: pickEndingTimeState,
    isLoading: isLoading$.value,
    add: add,
    canAdd: canAdd$.value,
  );
}

class AddPaymentState extends AddState {
  final TextEditingController amountTextController;
  final TextEditingController lessonHoursTextController;
  final TextEditingController hourlyRateTextController;
  final PickDateState pickDateState;
  final PickTimeState pickPayDayTimeState;

  AddPaymentState({
    required this.amountTextController,
    required this.lessonHoursTextController,
    required this.hourlyRateTextController,
    required this.pickDateState,
    required this.pickPayDayTimeState,
    required super.isLoading,
    required super.add,
    required super.canAdd,
  });
}

AddPaymentState useAddPaymentState(Contract contract) {
  var context = useContext();

  final isLoading$ = useState(false);
  final canAdd$ = useState(false);
  final amountTextController = useTextEditingController();
  final lessonHoursTextController = useTextEditingController();
  final hourlyRateTextController = useTextEditingController();
  final pickDateState = usePickDateState();
  final pickPayDayTimeState = usePickTimeState();

  useMemoized(() => amountTextController
      .addListener(() => canAdd$.value = amountTextController.text != ''));

  final add = useCallback(() async {
    try {
      isLoading$.value = true;
      DateTime payDateTime = DateTimeHelper.getDateTimeFromStates(
          pickDateState, pickPayDayTimeState);

      await FirebaseFirestore.instance
          .collection('contracts')
          .doc(contract.id)
          .update(
        {
          'payments': FieldValue.arrayUnion(
            [
              {
                'id':
                    '${contract.id}_${Timestamp.now().microsecondsSinceEpoch}',
                'createdAt': Timestamp.now(),
                'amount': int.parse(amountTextController.text),
                'payDate': DateTimeHelper.getTimestampFromDateTime(payDateTime),
              }
            ],
          )
        },
      );

      isLoading$.value = false;
      // ignore: use_build_context_synchronously
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Payment created.')),
      );
    } catch (error) {
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to create payment.')),
      );
    }
  }, [pickDateState, pickPayDayTimeState, amountTextController]);

  return AddPaymentState(
    amountTextController: amountTextController,
    lessonHoursTextController: lessonHoursTextController,
    hourlyRateTextController: hourlyRateTextController,
    pickDateState: pickDateState,
    pickPayDayTimeState: pickPayDayTimeState,
    isLoading: isLoading$.value,
    add: add,
    canAdd: canAdd$.value,
  );
}
