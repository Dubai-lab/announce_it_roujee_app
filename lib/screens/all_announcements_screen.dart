// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/announcement.dart';
import '../providers/announcement_provider.dart';

class AllAnnouncementsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final announcementProvider = Provider.of<AnnouncementProvider>(context);
    List<Announcement> announcements = announcementProvider.announcements;

    return Theme(
      data: ThemeData(
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          shadowColor: Colors.red.withOpacity(0.2),
          elevation: 4.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('All Announcements')),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: announcements.isEmpty
              ? Center(
                  child: Text(
                    'No announcements found.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: announcements.length,
                  itemBuilder: (context, index) {
                    Announcement ann = announcements[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        leading: Icon(
                          Icons.announcement,
                          color: Colors.red,
                          size: 40,
                        ),
                        title: Text(
                          ann.content.length > 50 ? '${ann.content.substring(0, 50)}...' : ann.content,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade900,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Status: ${ann.status}'),
                            Text('Owner ID: ${ann.owner}'),
                            Text('Start: ${ann.startDate.toLocal().toString().split(' ')[0]}'),
                            Text('End: ${ann.endDate.toLocal().toString().split(' ')[0]}'),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: DropdownButton<String>(
                                value: ann.status,
                                underline: SizedBox(),
                                items: ['pending', 'accepted', 'declined', 'active', 'deactivated']
                                    .map((status) => DropdownMenuItem(
                                          value: status,
                                          child: Text(
                                            status,
                                            style: TextStyle(color: Colors.red.shade900),
                                          ),
                                        ))
                                    .toList(),
                                onChanged: (newStatus) => _changeStatus(context, ann, newStatus!),
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteAnnouncement(context, ann.id),
                            ),
                          ],
                        ),
                        onTap: () => _viewAnnouncement(context, ann),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void _viewAnnouncement(BuildContext context, Announcement ann) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        title: Text(
          'Announcement Details',
          style: TextStyle(color: Colors.red.shade900),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Content: ${ann.content}'),
            SizedBox(height: 8),
            Text('Start Date: ${ann.startDate.toLocal().toString().split(' ')[0]}'),
            SizedBox(height: 8),
            Text('End Date: ${ann.endDate.toLocal().toString().split(' ')[0]}'),
            SizedBox(height: 8),
            Text('Status: ${ann.status}'),
            SizedBox(height: 8),
            Text('Owner ID: ${ann.owner}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _changeStatus(BuildContext context, Announcement ann, String newStatus) async {
    Announcement updated = Announcement(
      id: ann.id,
      owner: ann.owner,
      status: newStatus,
      content: ann.content,
      startDate: ann.startDate,
      endDate: ann.endDate,
    );
    await Provider.of<AnnouncementProvider>(context, listen: false).updateAnnouncement(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status updated'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _deleteAnnouncement(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        title: Text(
          'Delete Announcement',
          style: TextStyle(color: Colors.red.shade900),
        ),
        content: Text('Are you sure you want to delete this announcement?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          TextButton(
            onPressed: () async {
              await Provider.of<AnnouncementProvider>(context, listen: false).deleteAnnouncement(id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Announcement deleted'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
