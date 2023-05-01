import 'package:flutter/material.dart';

class BottomSheetBase extends StatelessWidget {
  const BottomSheetBase({
    Key? key,
    required this.child,
    this.height = 300,
  }) : super(key: key);

  final Widget child;
  final double? height;

  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    T? initialValue,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: builder,
    );
  }

  @override
  Widget build(BuildContext context) {
    double _height = (height ?? 300) + MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        color: Colors.white,
      ),
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      height: _height,
      child: Column(
        children: [
          SizedBox(
            height: _height,
            child: child,
          ),
        ],
      ),
    );
  }
}
