import 'package:evently_c17/models/user.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  MyUser? currentUser;
  updateUser(MyUser newUser) {
    currentUser = newUser;
  }
}
