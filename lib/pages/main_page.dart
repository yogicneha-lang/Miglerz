import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'date_card_page.dart';
import 'about_page.dart';
import 'home_page.dart';
import 'show_interest_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample profiles
    final List<Map<String, String>> profiles = [
      {
        "name": "Aarav Sharma",
        "age": "28",
        "bio": "Fitness • Books • Calm conversations",
        "image": "assets/default_profile.jpg"
      },
      {
        "name": "Riya Mehta",
        "age": "26",
        "bio": "Yoga • Art • Travel • Genuine connections",
        "image": "assets/default_profile.jpg"
      },
      {
        "name": "Karan Verma",
        "age": "30",
        "bio": "Entrepreneur • Movies • Good vibes",
        "image": "assets/default_profile.jpg"
      },
      {
        "name": "Julie Smith",
        "age": "27",
        "bio": "Yoga • Meditation • Healthy Lifestyle",
        "image": "assets/default_profile.jpg"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
       appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("The Date Card"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ---------------- LOGO ----------------
            Center(
              child: Image.asset(
                'assets/logo.png',
                width: 160,
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- MENU BAR ----------------
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _menuButton(context, "Home", "/home"),
                  _menuButton(context, "About", "/about"),
                  _menuButton(context, "Profiles", "/profilepage"),
                  _menuButton(context, "Print Date Card", "/datecard"),
                  _menuButton(context, "Connect", "/connect"),
                  _menuButton(context, "Interests", "/interests"),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- TITLE ----------------
            const Text(
              "People You Can Connect With",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- PROFILE CARDS ----------------
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 900;
                final cardWidth =
                    isWide ? constraints.maxWidth * 0.45 : constraints.maxWidth * 0.9;

                return Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: profiles.map((p) {
                      return _profileCard(
                        width: cardWidth,
                        name: p["name"]!,
                        age: p["age"]!,
                        bio: p["bio"]!,
                        image: p["image"]!,
                        context: context,
                      );
                    }).toList(),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ---------------- MENU BUTTON ----------------
  Widget _menuButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, route);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pink,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 5,
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  // ---------------- PROFILE CARD ----------------
  Widget _profileCard({
    required double width,
    required String name,
    required String age,
    required String bio,
    required String image,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProfilePage(), // Opens full profile page
          ),
        );
      },
      child: Container(
        width: width,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.pink.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 55,
              backgroundImage: AssetImage(image),
            ),
            const SizedBox(height: 15),
            Text(
              "$name, $age",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              bio,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Connect",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
