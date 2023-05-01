import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';
import 'package:payments_tracker/data/models/contract.dart';

class AddLessonState extends AddState {
  final TextEditingController titleTextController;
  final TextEditingController lessonHoursTextController;
  final TextEditingController hourlyRateTextController;

  AddLessonState({
    required this.titleTextController,
    required this.lessonHoursTextController,
    required this.hourlyRateTextController,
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
  final lessonHoursTextController = useTextEditingController();
  final hourlyRateTextController = useTextEditingController();

  useMemoized(() => titleTextEditingController.addListener(
      () => canAdd$.value = titleTextEditingController.text != ''));

  final add = useCallback(() async {
    try {
      isLoading$.value = true;
      print(
          'titleTextEditingController.text: ${titleTextEditingController.text}');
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
                'lessonHours': 2,
                'createdAt': Timestamp.now(),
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
  }, []);

  return AddLessonState(
    titleTextController: titleTextEditingController,
    lessonHoursTextController: lessonHoursTextController,
    hourlyRateTextController: hourlyRateTextController,
    isLoading: isLoading$.value,
    add: add,
    canAdd: canAdd$.value,
  );
}
