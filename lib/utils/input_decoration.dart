import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

UnderlineInputBorder _border(Color color, [double width = 1]) {
  return UnderlineInputBorder(
    borderSide: BorderSide(color: color, width: width),
  );
}

/// Shared look for text fields and dropdowns.
InputDecoration myInputDecoration() {
  return InputDecoration(
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(vertical: 10),
    errorStyle: const TextStyle(color: AppColor.error),
    enabledBorder: _border(AppColor.border),
    focusedBorder: _border(AppColor.ink, 1.5),
    errorBorder: _border(AppColor.error),
    focusedErrorBorder: _border(AppColor.error, 1.5),
  );
}
