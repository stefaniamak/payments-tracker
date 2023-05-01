import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';
import 'package:payments_tracker/data/models/client.dart';

class AddContractState extends AddState {
  final TextEditingController titleTextController;

  AddContractState({
    required this.titleTextController,
    required super.isLoading,
    required super.add,
    required super.canAdd,
  });
}

AddContractState useAddContractState(Client client) {
  var appUser = useLatestAppAuthUser()!;
  var context = useContext();

  final isLoading$ = useState(false);
  final canAdd$ = useState(false);
  final titleTextEditingController = useTextEditingController();

  useMemoized(() => titleTextEditingController.addListener(
      () => canAdd$.value = titleTextEditingController.text != ''));

  final add = useCallback(() async {
    try {
      isLoading$.value = true;
      print(
          'titleTextEditingController.text: ${titleTextEditingController.text}');
      await FirebaseFirestore.instance.collection('contracts').add({
        'appUserId': appUser.uid,
        'clientId': client.id,
        'title': titleTextEditingController.text,
        'type': 'private-lessons',
        'createdAt': Timestamp.now(),
      }).then((value) async {
        await FirebaseFirestore.instance
            .collection('contracts')
            .doc(value.id)
            .update({
          "id": value.id,
        });
      });

      isLoading$.value = false;
      // ignore: use_build_context_synchronously
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contract created.')),
      );
    } catch (error) {
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to create contract.')),
      );
    }
  }, []);

  return AddContractState(
    titleTextController: titleTextEditingController,
    isLoading: isLoading$.value,
    add: add,
    canAdd: canAdd$.value,
  );
}
