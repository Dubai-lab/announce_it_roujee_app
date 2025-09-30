// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/hive_service.dart';
import '../utils/auth_utils.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  final HiveService _hiveService;

  AuthProvider(this._hiveService);

  User? get currentUser => _currentUser;

  Future<bool> signUp(String email, String password, String firstName, String lastName, String phone, String address) async {
    if (_hiveService.getUserByEmail(email) != null) return false;
    String hashedPassword = hashPassword(password);
    int id = _hiveService.getNextUserId();
    User user = User(
      id: id,
      email: email,
      firstName: firstName,
      lastName: lastName,
      password: hashedPassword,
      phoneNumber: phone,
      address: address,
    );
    await _hiveService.addUser(user);
    _currentUser = user;
    notifyListeners();
    return true;
  }

  Future<bool> signIn(String email, String password) async {
    User? user = _hiveService.getUserByEmail(email);
    print('Sign in attempt for email: $email');
    print('User found: $user');
    if (user == null) {
      print('User not found');
      return false;
    }
    String hashed = hashPassword(password);
    print('Input hashed password: $hashed');
    print('Stored password: ${user.password}');
    if (user.password != hashed) {
      print('Password mismatch');
      return false;
    }
    _currentUser = user;
    notifyListeners();
    return true;
  }

  void signOut() {
    _currentUser = null;
    notifyListeners();
  }
}
