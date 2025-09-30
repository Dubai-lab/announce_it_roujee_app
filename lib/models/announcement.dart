// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:hive/hive.dart';

part 'announcement.g.dart';

@HiveType(typeId: 1)
class Announcement {
  @HiveField(0)
  int id;

  @HiveField(1)
  int owner;

  @HiveField(2)
  String status;

  @HiveField(3)
  String content;

  @HiveField(4)
  DateTime startDate;

  @HiveField(5)
  DateTime endDate;

  Announcement({
    required this.id,
    required this.owner,
    this.status = 'pending',
    required this.content,
    required this.startDate,
    required this.endDate,
  });

  Announcement.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        owner = map['owner'],
        status = map['status'] ?? 'pending',
        content = map['content'],
        startDate = DateTime.parse(map['start_date']),
        endDate = DateTime.parse(map['end_date']);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'owner': owner,
      'status': status,
      'content': content,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
    };
  }
}
