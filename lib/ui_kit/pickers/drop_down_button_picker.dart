import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/reusable_hooks.dart';

const List<String> list = <String>['One', 'Two', 'Three', 'Four'];

class DropDownButtonPicker extends HookWidget {
  const DropDownButtonPicker({super.key});

  @override
  Widget build(BuildContext context) {
    var pickItemState = usePickItemState(list);
    return DropdownButton<String>(
      value: pickItemState.value,
      icon: const Icon(Icons.arrow_downward),
      elevation: 16,
      style: const TextStyle(color: Colors.deepPurple),
      underline: Container(
        height: 2,
        color: Colors.deepPurpleAccent,
      ),
      onChanged: pickItemState.selectItem,
      items: pickItemState.items.map<DropdownMenuItem<String>>((value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value.toString()),
        );
      }).toList(),
    );
  }
}
