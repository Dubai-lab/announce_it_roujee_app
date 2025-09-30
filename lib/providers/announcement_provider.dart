// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import '../models/announcement.dart';
import '../services/hive_service.dart';

class AnnouncementProvider extends ChangeNotifier {
  final HiveService _hiveService;
  List<Announcement> _announcements = [];

  AnnouncementProvider(this._hiveService) {
    _loadAnnouncements();
  }

  List<Announcement> get announcements => _announcements;

  void _loadAnnouncements() {
    _announcements = _hiveService.getAllAnnouncements();
    notifyListeners();
  }

  Future<void> addAnnouncement(Announcement announcement) async {
    await _hiveService.addAnnouncement(announcement);
    _loadAnnouncements();
  }

  Future<void> updateAnnouncement(Announcement announcement) async {
    await _hiveService.updateAnnouncement(announcement);
    _loadAnnouncements();
  }

  Future<void> deleteAnnouncement(int id) async {
    await _hiveService.deleteAnnouncement(id);
    _loadAnnouncements();
  }

  List<Announcement> getAnnouncementsByOwner(int ownerId) {
    return _hiveService.getAnnouncementsByOwner(ownerId);
  }

  List<Announcement> getAnnouncementsByStatus(String status) {
    return _hiveService.getAnnouncementsByStatus(status);
  }
}
