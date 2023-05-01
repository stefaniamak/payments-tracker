import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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

  final isLoading$ = useState(false);
  final canAdd$ = useState(false);
  final nameTextEditingController = useTextEditingController();

  useMemoized(() => nameTextEditingController
      .addListener(() => canAdd$.value = nameTextEditingController.text != ''));

  final add = useCallback(() async {
    isLoading$.value = true;
    print('nameTextEditingController.text: ${nameTextEditingController.text}');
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
  }, []);

  return AddClientState(
    nameTextController: nameTextEditingController,
    isLoading: isLoading$.value,
    add: add,
    canAdd: canAdd$.value,
  );
}
