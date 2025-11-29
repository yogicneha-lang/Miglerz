import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _me;
  final List<UserModel> _requests = [];

  UserModel? get me => _me;
  List<UserModel> get requests => List.unmodifiable(_requests);

  void createProfile(String name, int age, String bio) {
    _me = UserModel(id: DateTime.now().millisecondsSinceEpoch.toString(), name: name, age: age, bio: bio);
    notifyListeners();
  }

  void addRequest(UserModel user) {
    _requests.add(user);
    notifyListeners();
  }

  void acceptRequest(String id) {
    final idx = _requests.indexWhere((r) => r.id == id);
    if (idx != -1) {
      _requests[idx].accepted = true;
      notifyListeners();
    }
  }

  void removeRequest(String id) {
    _requests.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
