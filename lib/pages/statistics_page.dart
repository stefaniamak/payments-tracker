import 'package:flutter/material.dart';

class StatisticsPage extends StatelessWidget {
  static const String id = '/statistics';
  const StatisticsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('staticstics page'),
          Text('comming soon :('),
        ],
      )),
    );
  }
}
