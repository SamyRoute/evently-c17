import 'package:evently_c17/models/event.dart';
import 'package:evently_c17/ui/main_layout/tabs/home/event_item.dart';
import 'package:flutter/material.dart';

class EventsListView extends StatelessWidget {
  final List<Event> events;
  const EventsListView({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) {
        return SizedBox(height: 16);
      },
      padding: EdgeInsets.all(15),
      itemCount: events.length,
      itemBuilder: (context, index) {
        return EventItem(event: events[index]);
      },
    );
  }
}
