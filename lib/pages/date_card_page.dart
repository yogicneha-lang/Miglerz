import 'package:flutter/material.dart';

class DateCardPage extends StatelessWidget {
  const DateCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Your Date Card"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ---------------- LOGO ----------------
            Center(
              child: Image.asset(
                'assets/logo.png',
                width: 150,
              ),
            ),

            const SizedBox(height: 20),

            // ----------- MENU BAR (same as home) -----------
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

            // ---------------- DATE CARD BOX ----------------
            Center(
              child: Container(
                width: 330,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.only(bottom: 40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.pink, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ---------- PROFILE PHOTO ----------
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        "assets/default_profile.jpg",
                        width: 130,
                        height: 130,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ---------- NAME ----------
                    const Text(
                      "Julie",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ---------- DETAILS ----------
                    const Text(
                      "Age: 25\nYoga Instructor | Wellness Coach",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 20),

                    // ---------- ABOUT ----------
                    const Text(
                      "I believe in mindful living, healthy relationships, "
                      "and building meaningful connections.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, height: 1.4),
                    ),

                    const SizedBox(height: 30),

                    // ---------- CONTACT BOX ----------
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.pink.shade50,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            "Contact Me",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.pink,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text("📞 9999999999"),
                          Text("📧 julie@example.com"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ---------- PRINT/SHARE BUTTON ----------
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 8,
                      ),
                      child: const Text(
                        "Print / Share Card",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------- MENU BUTTON (same as HomePage) -----------------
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
}
