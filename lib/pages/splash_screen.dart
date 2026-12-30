
import 'package:eperfuma/pages/onboarding_page.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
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
              Text('ePerfuma', style: AppTheme.logo.copyWith(fontSize: 56)),
              const SizedBox(height: 10),
              const Text(
                'Discover your signature scent',
                style: AppTheme.body,
              ),
              const SizedBox(height: 28),
              const CircularProgressIndicator(
                color: AppColor.ink,
                strokeWidth: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
