// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 0)
class User {
  @HiveField(0)
  int id;

  @HiveField(1)
  String email;

  @HiveField(2)
  String firstName;

  @HiveField(3)
  String lastName;

  @HiveField(4)
  String password;

  @HiveField(5)
  String phoneNumber;

  @HiveField(6)
  String address;

  @HiveField(7)
  bool isAdmin;

  User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.password,
    required this.phoneNumber,
    required this.address,
    this.isAdmin = false,
  });

  User.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        email = map['email'],
        firstName = map['first_name'],
        lastName = map['last_name'],
        password = map['password'],
        phoneNumber = map['phoneNumber'],
        address = map['address'],
        isAdmin = map['is_admin'] ?? false;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'password': password,
      'phoneNumber': phoneNumber,
      'address': address,
      'is_admin': isAdmin,
    };
  }
}
