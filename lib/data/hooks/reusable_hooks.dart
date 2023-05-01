import 'dart:ui';

import 'package:flutter_hooks/flutter_hooks.dart';

abstract class AddState {
  final bool isLoading;
  final VoidCallback add;
  final bool canAdd;

  AddState({required this.isLoading, required this.add, required this.canAdd});
}

class PickItemState {
  final dynamic value;
  final List<dynamic> items;
  final Function(dynamic) selectItem;

  PickItemState({
    required this.value,
    required this.items,
    required this.selectItem,
  });
}

PickItemState usePickItemState(List<dynamic> list) {
  final selectedItem$ = useState(list.first);

  final selectItem = useCallback((pickedItem) {
    selectedItem$.value = pickedItem;
  }, []);

  return PickItemState(
    value: selectedItem$.value,
    items: list,
    selectItem: selectItem,
  );
}
