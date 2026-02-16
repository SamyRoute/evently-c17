import 'package:flutter/material.dart';

class DateWidget extends StatelessWidget {
  const DateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [Icon(Icons.calendar_month_outlined)]);
  }
}
