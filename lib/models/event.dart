class Event {
  static const String collectionPath = "events";

  String id;
  String title;
  String description;
  String imgPath;
  DateTime dateTime;
  String eventType;
  bool isFavourite;
  Event({
    required this.eventType,
    required this.dateTime,
    required this.title,
    required this.description,
    required this.imgPath,
    this.isFavourite = false,
    this.id = '',
  });
  Event.fromFirestore(Map<String, dynamic> map)
    : this(
        id: map["id"],
        dateTime: DateTime.fromMillisecondsSinceEpoch(map["dateTime"]),
        description: map["description"],
        eventType: map["eventType"],
        imgPath: map["imgPath"],
        isFavourite: map["isFavourite"],
        title: map["title"],
      );

  toFirestore() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "imgPath": imgPath,
      "dateTime": dateTime.millisecondsSinceEpoch,
      "eventType": eventType,
      "isFavourite": isFavourite,
    };
  }

  // static List<Event> getEvents() {
  //   return [
  //     Event(
  //       eventType: "sport",
  //       dateTime: DateTime(2025, 1, 22),
  //       title: "Sport Event Title",
  //       imgPath: Assets.imagesSportLight,
  //       isFavourite: true,
  //     ),
  //     Event(
  //       eventType: "meeting",
  //       dateTime: DateTime(2025, 5, 10),
  //       title: "meeting Event Title",
  //       imgPath: Assets.imagesMeetingLight,
  //       isFavourite: false,
  //     ),
  //     Event(
  //       eventType: "book club",
  //       dateTime: DateTime(2025, 4, 5),
  //       title: "Book Club Event Title",
  //       imgPath: Assets.imagesBookClubLight,
  //       isFavourite: true,
  //     ),
  //     Event(
  //       eventType: "sport",
  //       dateTime: DateTime(2025, 9, 15),
  //       title: "Sport Event Title",
  //       imgPath: Assets.imagesSportLight,
  //       isFavourite: true,
  //     ),
  //   ];
  // }
}
