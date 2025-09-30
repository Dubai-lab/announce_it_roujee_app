// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/announcement.dart';
import '../providers/announcement_provider.dart';
import '../providers/auth_provider.dart';

class CreateAnnouncementScreen extends StatefulWidget {
  @override
  _CreateAnnouncementScreenState createState() => _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState extends State<CreateAnnouncementScreen> {
  final _formKey = GlobalKey<FormState>();
  String _content = '';
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(Duration(days: 7));

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        primaryColor: Colors.red,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.symmetric(vertical: 16.0),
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
        appBar: AppBar(title: Text('Create Announcement')),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.add_circle,
                    size: 80,
                    color: Colors.red,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Create New Announcement',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade900,
                    ),
                  ),
                  SizedBox(height: 32),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Announcement Content',
                      prefixIcon: Icon(Icons.text_fields, color: Colors.red),
                    ),
                    maxLines: 5,
                    validator: (value) => value!.isEmpty ? 'Enter content' : null,
                    onSaved: (value) => _content = value!,
                  ),
                  SizedBox(height: 20),
                  Card(
                    elevation: 4.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.calendar_today, color: Colors.red),
                              SizedBox(width: 8),
                              Text(
                                'Start Date: ${_startDate.toLocal().toString().split(' ')[0]}',
                                style: TextStyle(fontSize: 16),
                              ),
                              Spacer(),
                              IconButton(
                                icon: Icon(Icons.edit_calendar, color: Colors.red),
                                onPressed: () => _selectDate(context, true),
                              ),
                            ],
                          ),
                          Divider(),
                          Row(
                            children: [
                              Icon(Icons.calendar_today, color: Colors.red),
                              SizedBox(width: 8),
                              Text(
                                'End Date: ${_endDate.toLocal().toString().split(' ')[0]}',
                                style: TextStyle(fontSize: 16),
                              ),
                              Spacer(),
                              IconButton(
                                icon: Icon(Icons.edit_calendar, color: Colors.red),
                                onPressed: () => _selectDate(context, false),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _createAnnouncement,
                    child: Text(
                      'Create Announcement',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _selectDate(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _createAnnouncement() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final announcementProvider = Provider.of<AnnouncementProvider>(context, listen: false);
      int id = announcementProvider.announcements.isEmpty ? 1 : announcementProvider.announcements.last.id + 1;
      Announcement announcement = Announcement(
        id: id,
        owner: authProvider.currentUser!.id,
        content: _content,
        startDate: _startDate,
        endDate: _endDate,
      );
      await announcementProvider.addAnnouncement(announcement);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Announcement created successfully'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
