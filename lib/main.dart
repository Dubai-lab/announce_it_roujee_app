// Registration number: [Your Reg Number] // Name: [Your Name]

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/announcement.dart';
import 'services/hive_service.dart';
import 'providers/auth_provider.dart';
import 'providers/announcement_provider.dart';
import 'screens/auth/sign_in_screen.dart';
import 'screens/auth/sign_up_screen.dart';
import 'screens/home_screen.dart';
import 'screens/create_announcement_screen.dart';
import 'screens/my_announcements_screen.dart';
import 'screens/update_announcement_screen.dart';
import 'screens/all_announcements_screen.dart';
import 'screens/all_users_screen.dart';
import 'screens/search_announcements_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final hiveService = HiveService();
  await hiveService.init();
  runApp(
    MultiProvider(
      providers: [
        Provider<HiveService>.value(value: hiveService),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(hiveService),
        ),
        ChangeNotifierProvider<AnnouncementProvider>(
          create: (context) => AnnouncementProvider(hiveService),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AnnounceIT',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/signIn',
      routes: {
        '/signIn': (context) => SignInScreen(),
        '/signUp': (context) => SignUpScreen(),
        '/home': (context) => HomeScreen(),
        '/createAnnouncement': (context) => CreateAnnouncementScreen(),
        '/myAnnouncements': (context) => MyAnnouncementsScreen(),
        '/updateAnnouncement': (context) => UpdateAnnouncementScreen(announcement: ModalRoute.of(context)!.settings.arguments as Announcement),
        '/allAnnouncements': (context) => AllAnnouncementsScreen(),
        '/allUsers': (context) => AllUsersScreen(),
        '/searchAnnouncements': (context) => SearchAnnouncementsScreen(),
      },
    );
  }
}
