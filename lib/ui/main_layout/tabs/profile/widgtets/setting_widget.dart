import 'package:flutter/material.dart';

class SettingWidget extends StatelessWidget {
  final String title;
  final Widget actionIcon;
  const SettingWidget({
    super.key,
    required this.title,
    required this.actionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          Spacer(),
          Transform.scale(scale: .8, child: actionIcon),
        ],
      ),
    );
  }
}
