import 'package:flutter/material.dart';

import 'app_bar_title.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppBarTitle(), actions: []),
    );
  }
}
