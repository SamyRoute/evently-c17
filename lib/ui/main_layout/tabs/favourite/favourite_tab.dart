import 'package:evently_c17/ui/main_layout/tabs/home/events_list_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../providers/events_provider.dart';

class FavouriteTab extends StatelessWidget {
  const FavouriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    return EventsListView(
      events: context.read<EventsProvider>().favouriteEvents,
    );
  }
}
