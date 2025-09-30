// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/announcement.dart';
import '../providers/announcement_provider.dart';

class SearchAnnouncementsScreen extends StatefulWidget {
  @override
  _SearchAnnouncementsScreenState createState() => _SearchAnnouncementsScreenState();
}

class _SearchAnnouncementsScreenState extends State<SearchAnnouncementsScreen> {
  String _query = '';
  List<Announcement> _results = [];

  @override
  Widget build(BuildContext context) {
    final announcementProvider = Provider.of<AnnouncementProvider>(context);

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
            padding: EdgeInsets.symmetric(vertical: 12.0),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('Search Announcements')),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Search by content',
                  prefixIcon: Icon(Icons.search, color: Colors.red),
                ),
                onChanged: (value) => _query = value,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _results = announcementProvider.announcements
                        .where((ann) => ann.content.toLowerCase().contains(_query.toLowerCase()))
                        .toList();
                  });
                },
                child: Text('Search'),
              ),
              SizedBox(height: 16),
              Expanded(
                child: _results.isEmpty && _query.isNotEmpty
                    ? Center(
                        child: Text(
                          'No announcements found matching "$_query".',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      )
                    : _results.isEmpty
                        ? Center(
                            child: Text(
                              'Enter a search query and tap Search.',
                              style: TextStyle(fontSize: 18, color: Colors.grey),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _results.length,
                            itemBuilder: (context, index) {
                              Announcement ann = _results[index];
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
                                      Text('Start: ${ann.startDate.toLocal().toString().split(' ')[0]}'),
                                      Text('End: ${ann.endDate.toLocal().toString().split(' ')[0]}'),
                                    ],
                                  ),
                                  onTap: () => _viewAnnouncement(context, ann),
                                ),
                              );
                            },
                          ),
              ),
            ],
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
}
