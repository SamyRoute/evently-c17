class MyUser {
  static const String usersCollection = "users";

  String id;
  String name;
  String email;
  MyUser({required this.id, required this.name, required this.email});

  MyUser.fromFirestore(Map<String, dynamic> map)
    : this(id: map["id"], name: map["name"], email: map["email"]);

  toFirestore() {
    return {"id": id, "name": name, "email": email};
  }
}
