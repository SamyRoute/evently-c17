import 'package:evently_c17/models/event_type.dart';
import 'package:flutter/material.dart';

import '../../../../models/event.dart';
import 'app_bar_title.dart';
import 'events_list_view.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final eventTypes = EventType.getEventTypes(context);
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: eventTypes.length,
      child: Scaffold(
        appBar: AppBar(
          title: AppBarTitle(),
          actions: [],
          toolbarHeight: height * .1,
          bottom: buildTabBar(eventTypes, context),
        ),
        body: EventsListView(events: Event.getEvents()),
      ),
    );
  }

  TabBar buildTabBar(List<EventType> eventTypes, BuildContext context) {
    return TabBar(
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      dividerHeight: 0,

      onTap: (index) {
        //   logic
      },
      tabs: eventTypes.map((eventType) {
        return buildTab(eventType, context);
      }).toList(),
    );
  }

  Tab buildTab(EventType eventType, BuildContext context) {
    return Tab(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(eventType.icon),
            SizedBox(width: 15),
            Text(
              eventType.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
