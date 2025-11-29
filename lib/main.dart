import 'package:flutter/material.dart';
import 'package:minglerz_app/pages/home_page.dart';
import 'package:minglerz_app/pages/main_page.dart';
import 'package:minglerz_app/pages/profile_page.dart';
import 'package:minglerz_app/pages/create_profile_page.dart';
import 'package:minglerz_app/pages/about_page.dart';
import 'package:minglerz_app/pages/date_card_page.dart';
import 'package:minglerz_app/pages/show_interest_page.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Date Card',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
      routes: {
        '/profilepage': (context) => const ProfilePage(),        // if you have one
        '/register': (context) => const CreateProfilePage(),
        '/datecard': (context) => const DateCardPage(), 
        '/connect': (context) => const MainPage(),      // <-- THIS IS WHAT YOU NEED
        '/about': (context) => const AboutPage(),
        '/interests': (context) => const ShowInterestPage(),
        '/home': (context) => const HomePage(),

      },
    );
  }
}
