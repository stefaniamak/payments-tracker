import 'dart:ui';

abstract class AddState {
  final bool isLoading;
  final VoidCallback add;
  final bool canAdd;

  AddState({required this.isLoading, required this.add, required this.canAdd});
}
