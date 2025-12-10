import 'package:flutter/material.dart';
import 'profile_page.dart';


class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Profile',
      home: ProfilePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}