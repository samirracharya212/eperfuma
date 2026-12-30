
import 'package:eperfuma/models/onboarding_model.dart';
import 'package:eperfuma/pages/registration_page.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/widgets/my_button_widget.dart';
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
                    color: AppColor.mutedText,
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
              child: MyButtonWidget(
                text: currentPage == _items.length - 1
                    ? 'Get Started'
                    : 'Next',
                onPressed: nextPage,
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
            ? AppColor.ink
            : AppColor.border,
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
            color: AppColor.card,
            child: SvgPicture.asset(
              'assets/images/eperfuma_logo.svg',
              width: 150,
              height: 150,
            ),
          ),

          const SizedBox(height: 40),

          Text(
            item.title,
            textAlign: TextAlign.center,
            style: AppTheme.heading,
          ),

          const SizedBox(height: 15),

          Text(
            item.description,
            textAlign: TextAlign.center,
            style: AppTheme.body,
          ),

        ],
      ),
    );
  }
}
