import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("The Date Card"),
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),

          // ---------------- LOGO ----------------
          Center(
            child: Image.asset(
              'assets/logo.png',
              width: 180,
            ),
          ),

          const SizedBox(height: 20),

          // ----------- HORIZONTAL FANCY MENU BAR -----------
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _menuButton(context, "Home", "/home"),
                _menuButton(context, "About", "/about"),
                _menuButton(context, "Register", "/register"),
                _menuButton(context, "Profiles", "/profilepage"),
       
               // _menuButton(context, "Print Cards", "/print"),
                //_menuButton(context, "Preview", "/preview"),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // CONTENT
          const Text(
            "Welcome to The Date Card!",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // ----------------- FANCY MENU BUTTON -----------------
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
