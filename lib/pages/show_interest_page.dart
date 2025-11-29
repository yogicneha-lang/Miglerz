import 'package:flutter/material.dart';

class ShowInterestPage extends StatelessWidget {
  const ShowInterestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------ MENU BAR + LOGO ------------------
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("The Date Card"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Logo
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

            // ---------------- MAIN TITLE ----------------
            const Text(
              "People Interested in You",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),

            const Text(
              "These people have shown interest in connecting with you.",
              style: TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 30),

            // ---------------- CENTERED CONTENT ----------------
            Center(
              child: Container(
                width: 650,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _interestCard(
                      name: "Riya Sharma",
                      age: "27",
                      city: "Mumbai",
                      image: "assets/default_profile.jpg",
                    ),
                    const SizedBox(height: 20),

                    _interestCard(
                      name: "Aarav Khanna",
                      age: "30",
                      city: "Delhi",
                      image: "assets/default_profile.jpg",
                    ),
                    const SizedBox(height: 20),

                    _interestCard(
                      name: "Pooja Mehta",
                      age: "25",
                      city: "Bangalore",
                      image: "assets/default_profile.jpg",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ------------------ MENU BUTTON ------------------
  Widget _menuButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, route),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pink,
          elevation: 6,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  // ------------------ INTERESTED CARD ------------------
  Widget _interestCard({
    required String name,
    required String age,
    required String city,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          // Profile Picture
          CircleAvatar(
            radius: 45,
            backgroundImage: AssetImage(image),
          ),

          const SizedBox(width: 20),

          // Info Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "$age • $city",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          // Connect Button
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              "Connect",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
