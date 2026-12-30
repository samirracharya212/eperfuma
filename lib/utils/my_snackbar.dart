import 'package:material_ui/material_ui.dart';

enum SnackType {
  success(Colors.green, Icons.check_circle),
  error(Colors.red, Icons.error);

  const SnackType(this.color, this.icon);
  final MaterialColor color;
  final IconData icon;
}

void mySnackBar(
  BuildContext context,
  String message, {
  SnackType type = SnackType.success,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(type.icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
        backgroundColor: type.color.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
}
