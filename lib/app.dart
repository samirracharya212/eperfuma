
import 'package:eperfuma/pages/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ePerfuma',

      // Turn off Android's stretch effect when scrolling past the end.
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        overscroll: false,
      ),

      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF211F3D),
      ),

      home: const SplashScreen(),
    );
  }
}
