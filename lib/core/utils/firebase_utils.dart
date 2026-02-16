import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_c17/models/event.dart';

import '../../models/user.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUserCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.usersCollection)
        .withConverter<MyUser>(
          fromFirestore: (snapshot, _) =>
              MyUser.fromFirestore(snapshot.data() ?? {}),
          toFirestore: (user, _) => user.toFirestore(),
        );
  }

  static CollectionReference<Event> getEventsCollection(String userId) {
    return getUserCollection()
        .doc(userId)
        .collection(Event.collectionPath)
        .withConverter<Event>(
          fromFirestore: (snapshot, _) =>
              Event.fromFirestore(snapshot.data() ?? {}),
          toFirestore: (event, _) => event.toFirestore(),
        );
  }

  static Future<void> addUserToFirestore(MyUser user) async {
    await getUserCollection().doc(user.id).set(user);
  }

  static Future<void> addEventToFirestore(Event event, String userId) async {
    DocumentReference<Event> docRef = getEventsCollection(userId).doc();
    event.id = docRef.id;
    await docRef.set(event);
  }

  Future<MyUser?> getUserFromFirestore(String id) async {
    var docSnapshot = await getUserCollection().doc(id).get();
    return docSnapshot.data();
  }

  static Future<List<Event>> getEventsFromFirestore(String userId) async {
    QuerySnapshot<Event> querySnapshot = await getEventsCollection(
      userId,
    ).orderBy("dateTime", descending: false).get();
    final events = querySnapshot.docs.map((doc) => doc.data()).toList();
    return events;
  }

  static filterByEventType({
    required String userId,
    required String eventType,
  }) async {
    print("userId:- $userId");
    print("eventType:- $eventType");
    QuerySnapshot<Event> querySnapshot = await getEventsCollection(userId)
        .orderBy("dateTime", descending: false)
        .where("eventType", isEqualTo: eventType)
        .get();
    final events = querySnapshot.docs.map((doc) => doc.data()).toList();

    return events;
  }

  static updateEventFavourite(Event event, String userId) {
    getEventsCollection(
      userId,
    ).doc(event.id).update({"isFavourite": event.isFavourite});
  }

  static filterFavouriteEvents({required String userId}) async {
    QuerySnapshot<Event> querySnapshot = await getEventsCollection(userId)
        .orderBy("dateTime", descending: false)
        .where("isFavourite", isEqualTo: true)
        .get();
    final events = querySnapshot.docs.map((doc) => doc.data()).toList();

    return events;
  }
}
