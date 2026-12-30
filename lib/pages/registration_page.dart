import 'package:eperfuma/pages/dashboard_page.dart';
import 'package:eperfuma/pages/login_page.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/validators.dart';
import 'package:eperfuma/widgets/auth_header_widget.dart';
import 'package:eperfuma/widgets/my_button_widget.dart';
import 'package:eperfuma/widgets/my_dropdown_form_field.dart';
import 'package:eperfuma/widgets/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullnameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
    );
  }

  void _goToLogin() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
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
                  const AuthHeaderWidget(),
                  const SizedBox(height: 50),
                  MyTextFormField(
                    controller: _fullnameController,
                    labelText: 'Full name',
                    validator: Validators.fullname,
                  ),
                  const SizedBox(height: 20),
                  MyTextFormField(
                    controller: _emailController,
                    labelText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 20),
                  MyTextFormField(
                    controller: _phoneController,
                    labelText: 'Phone number',
                    keyboardType: TextInputType.phone,
                    validator: Validators.phoneNumber,
                  ),
                  const SizedBox(height: 20),
                  MyTextFormField(
                    controller: _addressController,
                    labelText: 'Address',
                    keyboardType: TextInputType.streetAddress,
                    validator: Validators.address,
                  ),
                  const SizedBox(height: 20),
                  MyDropdownFormField(
                    labelText: 'Gender',
                    items: const ['Male', 'Female', 'Other'],
                    // TODO: keep the value once sign-up is sent to a backend.
                    onChanged: (_) {},
                    validator: Validators.gender,
                  ),
                  const SizedBox(height: 20),
                  MyTextFormField(
                    controller: _passwordController,
                    labelText: 'Password',
                    obscureText: true,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 20),
                  MyTextFormField(
                    controller: _confirmPasswordController,
                    labelText: 'Confirm password',
                    obscureText: true,
                    validator: (value) => Validators.confirmPassword(
                      value,
                      _passwordController.text,
                    ),
                  ),
                  const SizedBox(height: 35),
                  MyButtonWidget(text: 'Sign Up', onPressed: _register),
                  const SizedBox(height: 15),
                  Center(
                    child: TextButton(
                      onPressed: _goToLogin,
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: AppColor.mutedText,
                          fontSize: 12,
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
