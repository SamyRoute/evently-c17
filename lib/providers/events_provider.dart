import 'package:evently_c17/core/utils/firebase_utils.dart';
import 'package:evently_c17/models/event.dart';
import 'package:flutter/material.dart';

class EventsProvider extends ChangeNotifier {
  List<Event> events = [];
  List<Event> filterEvents = [];
  List<Event> favouriteEvents = [];
  int selectedIndex = 0;
  getAllEvents(String uid) async {
    events = await FirebaseUtils.getEventsFromFirestore(uid);
    print("events length:- ${events.length}");
    notifyListeners();
  }

  filterEventsByEventType(String eventType, String uid) async {
    filterEvents = await FirebaseUtils.filterByEventType(
      eventType: eventType,
      userId: uid,
    );
    print("filterEvents length:- ${filterEvents.length}");
    notifyListeners();
  }

  changeSelectedIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  updateEventFavourite(Event event, String userId) {
    FirebaseUtils.updateEventFavourite(event, userId);
    notifyListeners();
  }

  filterFavouriteEvents(String userId) async {
    favouriteEvents = await FirebaseUtils.filterFavouriteEvents(userId: userId);
    notifyListeners();
  }
}
