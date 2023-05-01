import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/hooks/picker_hooks.dart';

class DropDownButtonPicker extends HookWidget {
  final PickItemState pickItemState;

  const DropDownButtonPicker({super.key, required this.pickItemState});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: pickItemState.value.toString(),
      // icon: const Icon(Icons.arrow_downward),
      elevation: 16,
      style: const TextStyle(color: Colors.deepPurple),
      underline: Container(
        height: 2,
        color: Colors.deepPurpleAccent,
      ),
      onChanged: pickItemState.selectItem,
      items: pickItemState.items.map<DropdownMenuItem<String>>((value) {
        return DropdownMenuItem<String>(
          value: value.toString(),
          child: Text(value.toString()),
        );
      }).toList(),
    );
  }
}
