import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A question followed by an underlined link, e.g. "Already have an
/// account? Log in".
class AuthLinkWidget extends StatelessWidget {
  const AuthLinkWidget({
    super.key,
    required this.question,
    required this.linkText,
    required this.onPressed,
  });

  final String question;
  final String linkText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: AppTheme.body),
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: AppColor.ink,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            minimumSize: const Size(48, 48),
          ),
          child: Text(
            linkText,
            style: const TextStyle(
              fontFamily: AppTheme.sans,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
