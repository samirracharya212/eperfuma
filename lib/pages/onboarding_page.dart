
import 'package:eperfuma/models/onboarding_model.dart';
import 'package:eperfuma/pages/registration_page.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _items = [
    OnboardingModel(
      title: 'Discover Your Signature Scent',
      description:
          'Explore beautiful fragrances and find the perfect scent for you.',
    ),
    OnboardingModel(
      title: 'Explore Your Favourite Brands',
      description:
          'Discover different perfume brands and fragrance collections.',
    ),
    OnboardingModel(
      title: 'Shop Your Favourite Perfumes',
      description:
          'Find your favourite fragrances and enjoy a convenient shopping experience.',
    ),
  ];

  PageController controller = PageController();

  int currentPage = 0;

  void nextPage() {
    if (currentPage < _items.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const RegistrationPage(),
        ),
      );
    }
  }

  void skipPage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const RegistrationPage(),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: skipPage,
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(0xFFA9A5C4),
                  ),
                ),
              ),
            ),

            // Onboarding pages
            Expanded(
              child: PageView(
                controller: controller,

                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },

                children: [
                  for (final item in _items) onboardingContent(item),
                ],
              ),
            ),

            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _items.length; i++) indicator(i),
              ],
            ),

            const SizedBox(height: 25),

            // Next button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFF4B978),
                    foregroundColor: Color(0xFF211F3D),
                  ),
                  child: Text(
                    currentPage == _items.length - 1
                        ? 'Get Started'
                        : 'Next',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

          ],
        ),
      ),
    );
  }

  // Page indicator
  Widget indicator(int index) {
    return Container(
      margin: const EdgeInsets.all(4),
      height: 8,
      width: currentPage == index ? 22 : 8,
      decoration: BoxDecoration(
        color: currentPage == index
            ? Color(0xFFF4B978)
            : Color(0xFFA9A5C4),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  // Onboarding content
  Widget onboardingContent(OnboardingModel item) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              color: Color(0xFF302D58),
              borderRadius: BorderRadius.circular(25),
            ),
            child: SvgPicture.asset(
              'assets/images/eperfuma_logo.svg',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 40),

          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            item.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFA9A5C4),
              fontSize: 14,
              height: 1.6,
            ),
          ),

        ],
      ),
    );
  }
}
