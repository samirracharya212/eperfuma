import 'package:eperfuma/pages/login_page.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/widgets/my_outlined_button_widget.dart';
import 'package:material_ui/material_ui.dart';

/// The Account tab of the dashboard.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  void _signOut(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Account', style: AppTheme.heading),
          const SizedBox(height: 16),
          Container(
            color: AppColor.sand,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Dummy user until the backend is connected.
                Text(
                  'Demo User',
                  style: AppTheme.heading.copyWith(fontSize: 26),
                ),
                const SizedBox(height: 4),
                const Text('user@eperfuma.com', style: AppTheme.body),
                const SizedBox(height: 20),
                MyOutlinedButtonWidget(
                  text: 'Sign out',
                  onPressed: () => _signOut(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
