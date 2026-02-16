import 'package:flutter/material.dart';

class DateAndTimeWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final String chooseText;
  final VoidCallback onTap;

  const DateAndTimeWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.chooseText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).primaryColor),
        const SizedBox(width: 10),
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        Spacer(),
        TextButton(onPressed: onTap, child: Text(chooseText)),
      ],
    );
  }
}
