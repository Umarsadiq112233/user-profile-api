import 'package:flutter/material.dart';
import 'package:week4_api_integration/screens/users_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week 4 - API Integration',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF176BFF),
        useMaterial3: true,
      ),
      home: const UsersListScreen(),
    );
  }
}
