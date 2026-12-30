import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class MyOutlinedButtonWidget extends StatelessWidget {
  const MyOutlinedButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        foregroundColor: AppColor.ink,
        side: const BorderSide(color: AppColor.border),
        shape: const RoundedRectangleBorder(),
      ),
      child: Text(text.toUpperCase(), style: AppTheme.button),
    );
  }
}
