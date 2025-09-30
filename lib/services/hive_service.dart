// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:hive_flutter/hive_flutter.dart';
import '../models/user.dart';
import '../models/announcement.dart';
import '../utils/auth_utils.dart';

class HiveService {
  late Box<User> _usersBox;
  late Box<Announcement> _announcementsBox;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserAdapter());
    Hive.registerAdapter(AnnouncementAdapter());
    _usersBox = await Hive.openBox<User>('users');
    _announcementsBox = await Hive.openBox<Announcement>('announcements');
    if (_usersBox.isEmpty) {
      User admin = User(
        id: 1,
        email: 'admin@admin.com',
        firstName: 'Admin',
        lastName: 'User',
        password: hashPassword('admin'),
        phoneNumber: '1234567890',
        address: 'Admin Address',
        isAdmin: true,
      );
      await addUser(admin);
    }
  }

  // User CRUD
  Future<void> addUser(User user) async {
    await _usersBox.put(user.id, user);
  }

  User? getUser(int id) {
    return _usersBox.get(id);
  }

  List<User> getAllUsers() {
    return _usersBox.values.toList();
  }

  Future<void> updateUser(User user) async {
    await _usersBox.put(user.id, user);
  }

  Future<void> deleteUser(int id) async {
    await _usersBox.delete(id);
  }

  User? getUserByEmail(String email) {
    try {
      return _usersBox.values.firstWhere((user) => user.email == email);
    } catch (e) {
      return null;
    }
  }

  // Announcement CRUD
  Future<void> addAnnouncement(Announcement announcement) async {
    await _announcementsBox.put(announcement.id, announcement);
  }

  Announcement? getAnnouncement(int id) {
    return _announcementsBox.get(id);
  }

  List<Announcement> getAllAnnouncements() {
    return _announcementsBox.values.toList();
  }

  List<Announcement> getAnnouncementsByOwner(int ownerId) {
    return _announcementsBox.values.where((ann) => ann.owner == ownerId).toList();
  }

  List<Announcement> getAnnouncementsByStatus(String status) {
    return _announcementsBox.values.where((ann) => ann.status == status).toList();
  }

  Future<void> updateAnnouncement(Announcement announcement) async {
    await _announcementsBox.put(announcement.id, announcement);
  }

  Future<void> deleteAnnouncement(int id) async {
    await _announcementsBox.delete(id);
  }

  // Utility
  int getNextUserId() {
    return _usersBox.isEmpty ? 1 : (_usersBox.keys.last as int) + 1;
  }

  int getNextAnnouncementId() {
    return _announcementsBox.isEmpty ? 1 : (_announcementsBox.keys.last as int) + 1;
  }
}
