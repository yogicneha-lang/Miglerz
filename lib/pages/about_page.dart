import 'package:flutter/material.dart';
import 'main_page.dart';
import 'profile_page.dart';
import 'date_card_page.dart';
import 'create_profile_page.dart';
import 'show_interest_page.dart';
import 'home_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------------- APPBAR ----------------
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
                width: 150,
              ),
            ),

            const SizedBox(height: 20),

            // ----------- HORIZONTAL FANCY MENU BAR -----------
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _menuButton(context, "Home", "/home"),
                  _menuButton(context, "About", "/about"),
                  _menuButton(context, "Register", "/register"),
                  _menuButton(context, "Profiles", "/profilepage"),
                  //_menuButton(context, "Connect", "/connect"),
                  //_menuButton(context, "Date Card", "/datecard"),
                  //_menuButton(context, "Interests", "/interests"),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ---------------- PAGE TITLE ----------------
            const Text(
              "About The Date Card",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- PAGE CONTENT ----------------
            LayoutBuilder(
              builder: (context, constraints) {
                final bool isWide = constraints.maxWidth > 900;
                final double width =
                    isWide ? constraints.maxWidth * 0.6 : constraints.maxWidth * 0.9;

                return Column(
                  children: [
                    _infoCard(
                      width,
                      "About & Membership",
                      "The Date Card is designed for sincere individuals who value meaningful connections. "
                      "Membership gives access to verified profiles and private introductions.",
                    ),
                    _infoCard(
                      width,
                      "The Problem",
                      "Modern dating apps lack emotional connection and authenticity. "
                      "People keep swiping with no real understanding of who they are meeting.",
                    ),
                    _infoCard(
                      width,
                      "The Solution",
                      "The Date Card uses a unique, secure code that lets you share your profile in a personal yet private way.",
                    ),
                    _infoCard(
                      width,
                      "Advantages & Benefits",
                      "• Personalized yet private introductions\n"
                      "• Verified profiles ensure safety\n"
                      "• Exclusive guides & partner savings\n"
                      "• Real connections without endless swiping",
                    ),
                    const SizedBox(height: 40),
                  ],
                );
              },
            ),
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
          elevation: 6,
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  // ---------------- CARD DESIGN ----------------
  Widget _infoCard(double width, String title, String text) {
    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.pink.shade100, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.pink,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 17,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
