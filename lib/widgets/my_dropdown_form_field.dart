import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/utils/input_decoration.dart';
import 'package:material_ui/material_ui.dart';

class MyDropdownFormField extends StatelessWidget {
  const MyDropdownFormField({
    super.key,
    required this.labelText,
    required this.items,
    required this.onChanged,
    this.validator,
  });

  final String labelText;
  final List<String> items;
  final ValueChanged<String?> onChanged;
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
        DropdownButtonFormField<String>(
          items: [
            for (final item in items)
              DropdownMenuItem(value: item, child: Text(item)),
          ],
          onChanged: onChanged,
          validator: validator,
          isExpanded: true,
          dropdownColor: AppColor.cream,
          iconEnabledColor: AppColor.mutedText,
          style: const TextStyle(
            fontFamily: AppTheme.sans,
            color: AppColor.ink,
            fontSize: 15,
          ),
          decoration: myInputDecoration(),
        ),
      ],
    );
  }
}
