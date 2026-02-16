// import 'package:evently_c17/models/event_type.dart';
// import 'package:flutter/material.dart';
//
// import 'event_type_tab_widget.dart';
//
// class EventTypesListView extends StatelessWidget {
//   const EventTypesListView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final eventTypes = EventType.getEventTypes(context).sublist(1);
//     return SizedBox(
//       height: 50,
//
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemBuilder: (context, index) =>
//             EventTypeTabWidget(eventType: eventTypes[index], isSelected: fal),
//         separatorBuilder: (context, index) => SizedBox(width: 15),
//         itemCount: eventTypes.length,
//       ),
//     );
//   }
// }
