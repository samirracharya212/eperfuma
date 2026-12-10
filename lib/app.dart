
import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ePerfuma',

      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF211F3D),
      ),

      home: const SplashPage(),
    );
  }
}
