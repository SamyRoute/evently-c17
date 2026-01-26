import 'package:evently_c17/generated/assets.dart';

class Event {
  final String title;
  final String imgPath;
  final DateTime dateTime;
  final String eventType;
  final bool isFavourite;
  Event({
    required this.eventType,
    required this.dateTime,
    required this.title,
    required this.imgPath,
    required this.isFavourite,
  });
  static List<Event> getEvents() {
    return [
      Event(
        eventType: "sport",
        dateTime: DateTime(2025, 1, 22),
        title: "Sport Event Title",
        imgPath: Assets.imagesSportLight,
        isFavourite: true,
      ),
      Event(
        eventType: "meeting",
        dateTime: DateTime(2025, 5, 10),
        title: "meeting Event Title",
        imgPath: Assets.imagesMeetingLight,
        isFavourite: false,
      ),
      Event(
        eventType: "book club",
        dateTime: DateTime(2025, 4, 5),
        title: "Book Club Event Title",
        imgPath: Assets.imagesBookClubLight,
        isFavourite: true,
      ),
      Event(
        eventType: "sport",
        dateTime: DateTime(2025, 9, 15),
        title: "Sport Event Title",
        imgPath: Assets.imagesSportLight,
        isFavourite: true,
      ),
    ];
  }
}
