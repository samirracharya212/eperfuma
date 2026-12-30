import 'package:eperfuma/models/login_model.dart';
import 'package:eperfuma/pages/dashboard_page.dart';
import 'package:eperfuma/pages/registration_page.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/my_snackbar.dart';
import 'package:eperfuma/utils/validators.dart';
import 'package:eperfuma/widgets/auth_header_widget.dart';
import 'package:eperfuma/widgets/my_button_widget.dart';
import 'package:eperfuma/widgets/my_outlined_button_widget.dart';
import 'package:eperfuma/widgets/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Hardcoded user until the backend is connected.
  static const _demoUser = LoginModel(
    email: 'user@eperfuma.com',
    password: 'perfume123',
  );

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    final login = LoginModel(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (login.email != _demoUser.email ||
        login.password != _demoUser.password) {
      mySnackBar(context, 'Invalid email or password', type: SnackType.error);
      return;
    }

    mySnackBar(context, 'Login successful');
    _goToDashboard();
  }

  void _goToDashboard() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
    );
  }

  void _goToRegistration() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const RegistrationPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AuthHeaderWidget(
                    subtitle: 'Sign in to save favourites and track orders.',
                  ),
                  const SizedBox(height: 35),
                  MyTextFormField(
                    controller: _emailController,
                    labelText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 20),
                  MyTextFormField(
                    controller: _passwordController,
                    labelText: 'Password',
                    obscureText: true,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 15),
                  MyButtonWidget(text: 'Sign in', onPressed: _login),
                  const SizedBox(height: 12),
                  MyOutlinedButtonWidget(
                    text: 'Continue as guest',
                    onPressed: _goToDashboard,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Don’t have an account?',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColor.mutedText, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton(
                      onPressed: _goToRegistration,
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          color: AppColor.mutedText,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
