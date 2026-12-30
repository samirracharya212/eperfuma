import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/utils/input_decoration.dart';
import 'package:material_ui/material_ui.dart';

class MyTextFormField extends StatelessWidget {
  const MyTextFormField({
    super.key,
    required this.controller,
    required this.labelText,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
  });

  final TextEditingController controller;
  final String labelText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText.toUpperCase(),
          style: AppTheme.fieldLabel,
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          style: const TextStyle(color: AppColor.ink, fontSize: 15),
          decoration: myInputDecoration(),
        ),
      ],
    );
  }
}
