import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../providers/user_provider.dart';

class AppBarTitle extends StatelessWidget {
  const AppBarTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userProvider = context.read<UserProvider>();
    // mapper
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome Back ✨", style: theme.textTheme.bodyMedium),
              Text(
                userProvider.currentUser?.id ?? '',
                style: theme.textTheme.headlineLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
