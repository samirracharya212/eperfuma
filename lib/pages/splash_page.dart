
import 'package:material_ui/material_ui.dart';
import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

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
