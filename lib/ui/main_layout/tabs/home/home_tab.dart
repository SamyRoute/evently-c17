import 'package:evently_c17/models/event_type.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../providers/events_provider.dart';
import '../../../../providers/user_provider.dart';
import 'app_bar_title.dart';
import 'events_list_view.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late final EventsProvider eventsProvider;
  @override
  void initState() {
    eventsProvider = context.read<EventsProvider>();
    // getEvents();
    // TODO: implement initState
    super.initState();
  }

  // getEvents() async {
  //   await eventsProvider.getAllEvents(
  //     context.read<UserProvider>().currentUser!.id,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    // getEvents();
    final eventTypes = EventType.getEventTypes(context);
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final eventsProvider = context.watch<EventsProvider>();
    return DefaultTabController(
      length: eventTypes.length,
      child: Scaffold(
        appBar: AppBar(
          title: AppBarTitle(),
          actions: [],
          toolbarHeight: height * .1,
          bottom: buildTabBar(eventTypes, context),
        ),
        body: EventsListView(
          events: eventsProvider.selectedIndex == 0
              ? eventsProvider.events
              : eventsProvider.filterEvents,
        ),
      ),
    );
  }

  TabBar buildTabBar(List<EventType> eventTypes, BuildContext context) {
    return TabBar(
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      dividerHeight: 0,

      onTap: (index) {
        context.read<EventsProvider>().changeSelectedIndex(index);
        //   logic
        if (index == 0) {
          context.read<EventsProvider>().getAllEvents(
            context.read<UserProvider>().currentUser?.id ?? '',
          );
          setState(() {});
        } else {
          context.read<EventsProvider>().filterEventsByEventType(
            eventTypes[index].name,
            context.read<UserProvider>().currentUser?.id ?? '',
          );
          setState(() {});
        }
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
