import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AuthHeaderWidget extends StatelessWidget {
  const AuthHeaderWidget({super.key, this.subtitle});

  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'ePerfuma',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontStyle: FontStyle.italic,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColor.mutedText, fontSize: 14),
          ),
        ],
      ],
    );
  }
}
