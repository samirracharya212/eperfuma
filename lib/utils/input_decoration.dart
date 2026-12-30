import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

OutlineInputBorder _border([BorderSide side = BorderSide.none]) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: side,
  );
}

/// Shared look for text fields and dropdowns.
InputDecoration myInputDecoration() {
  return InputDecoration(
    filled: true,
    fillColor: AppColor.card,
    errorStyle: const TextStyle(color: AppColor.error),
    border: _border(),
    errorBorder: _border(const BorderSide(color: AppColor.error)),
    focusedErrorBorder: _border(
      const BorderSide(color: AppColor.error, width: 2),
    ),
  );
}
