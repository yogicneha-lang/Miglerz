import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
const HomePage({super.key});


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Home Page'),
backgroundColor: Colors.pink,
),
drawer: Drawer(
child: ListView(
padding: EdgeInsets.zero,
children: [
const DrawerHeader(
decoration: BoxDecoration(color: Colors.pink),
child: Text('The Date Card', style: TextStyle(color: Colors.white, fontSize: 20)),
),
ListTile(title: const Text('Home'), onTap: () => Navigator.pushNamed(context, '/')),
ListTile(title: const Text('About'), onTap: () => Navigator.pushNamed(context, '/about')),
ListTile(title: const Text('Profiles'), onTap: () => Navigator.pushNamed(context, '/profilepage')),
ListTile(title: const Text('Register'), onTap: () => Navigator.pushNamed(context, '/pages/createprofilepage')),
ListTile(title: const Text('Print Cards'), onTap: () => Navigator.pushNamed(context, '/print')),
ListTile(title: const Text('Preview Layout'), onTap: () => Navigator.pushNamed(context, '/preview')),
],
),
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Image.asset(
'assets/logo.png',
width: 180,
),
const SizedBox(height: 20),
const Text(
'Welcome to The Date Card',
style: TextStyle(fontSize: 22),
),
],
),
));
}
}