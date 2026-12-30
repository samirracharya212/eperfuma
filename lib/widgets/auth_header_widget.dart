import 'package:eperfuma/utils/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class AuthHeaderWidget extends StatelessWidget {
  const AuthHeaderWidget({super.key, this.subtitle});

  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('ePerfuma', style: AppTheme.logo.copyWith(fontSize: 52)),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(subtitle!, style: AppTheme.body),
        ],
      ],
    );
  }
}
