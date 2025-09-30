// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user.dart';
import '../services/hive_service.dart';

class AllUsersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final hiveService = Provider.of<HiveService>(context);
    List<User> users = hiveService.getAllUsers();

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
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('All Users')),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: users.isEmpty
              ? Center(
                  child: Text(
                    'No users found.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    User user = users[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        leading: Icon(
                          user.isAdmin ? Icons.admin_panel_settings : Icons.person,
                          color: Colors.red,
                          size: 40,
                        ),
                        title: Text(
                          '${user.firstName} ${user.lastName}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade900,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Email: ${user.email}'),
                            Text('Phone: ${user.phoneNumber}'),
                            Text('Admin: ${user.isAdmin ? 'Yes' : 'No'}'),
                          ],
                        ),
                        onTap: () => _viewUser(context, user),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void _viewUser(BuildContext context, User user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        title: Text(
          'User Details',
          style: TextStyle(color: Colors.red.shade900),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${user.firstName} ${user.lastName}'),
            SizedBox(height: 8),
            Text('Email: ${user.email}'),
            SizedBox(height: 8),
            Text('Phone: ${user.phoneNumber}'),
            SizedBox(height: 8),
            Text('Address: ${user.address}'),
            SizedBox(height: 8),
            Text('Admin: ${user.isAdmin ? 'Yes' : 'No'}'),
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
