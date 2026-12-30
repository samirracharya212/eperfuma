import 'package:eperfuma/utils/app_color.dart';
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
          labelText,
          style: const TextStyle(color: AppColor.mutedText, fontSize: 12),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          items: [
            for (final item in items)
              DropdownMenuItem(value: item, child: Text(item)),
          ],
          onChanged: onChanged,
          validator: validator,
          isExpanded: true,
          dropdownColor: AppColor.card,
          iconEnabledColor: AppColor.mutedText,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: myInputDecoration(),
        ),
      ],
    );
  }
}
