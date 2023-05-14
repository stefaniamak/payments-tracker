import 'package:flutter/material.dart';

class OverviewPage extends StatelessWidget {
  static const String id = '/overview';
  const OverviewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('overview page'),
          Text('comming soon :('),
        ],
      )),
    );
  }
}
