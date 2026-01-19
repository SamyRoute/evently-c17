import 'package:flutter/material.dart';

class AppBarTitle extends StatelessWidget {
  const AppBarTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome Back ✨", style: theme.textTheme.bodyMedium),
            Text("John Doe", style: theme.textTheme.headlineLarge),
          ],
        ),
      ],
    );
  }
}
