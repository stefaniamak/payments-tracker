import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/data/hooks/auth_hooks.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';

class AddClientState extends AddState {
  final TextEditingController nameTextController;

  AddClientState({
    required this.nameTextController,
    required super.isLoading,
    required super.add,
    required super.canAdd,
  });
}

AddClientState useAddClientState() {
  var appUser = useLatestAppAuthUser()!;
  var context = useContext();

  final isLoading$ = useState(false);
  final canAdd$ = useState(false);
  final nameTextEditingController = useTextEditingController();

  useMemoized(() => nameTextEditingController
      .addListener(() => canAdd$.value = nameTextEditingController.text != ''));

  final add = useCallback(() async {
    try {
      isLoading$.value = true;
      print(
          'nameTextEditingController.text: ${nameTextEditingController.text}');
      await FirebaseFirestore.instance.collection('clients').add({
        'name': nameTextEditingController.text,
        'creatorId': appUser.uid,
        'dateCreated': Timestamp.now(),
      }).then((value) async {
        await FirebaseFirestore.instance
            .collection('clients')
            .doc(value.id)
            .update({
          "id": value.id,
        });
      });

      isLoading$.value = false;
      // ignore: use_build_context_synchronously
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Client created.')),
      );
    } catch (error) {
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to create client.')),
      );
    }
  }, []);

  return AddClientState(
    nameTextController: nameTextEditingController,
    isLoading: isLoading$.value,
    add: add,
    canAdd: canAdd$.value,
  );
}
