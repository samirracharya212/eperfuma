
import 'package:eperfuma/pages/onboarding_page.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                'ePerfuma',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Discover your signature scent',
                style: TextStyle(
                  color: Color(0xFFA9A5C4),
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 20),

              const CircularProgressIndicator(
                color: Color(0xFFF4B978),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
