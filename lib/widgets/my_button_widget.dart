import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        backgroundColor: AppColor.gold,
        foregroundColor: AppColor.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
