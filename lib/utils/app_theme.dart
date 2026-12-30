import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static const String serif = 'CormorantGaramond';
  static const String sans = 'Manrope';

  /// The italic "ePerfuma" wordmark. Set the size with copyWith.
  static const TextStyle logo = TextStyle(
    fontFamily: serif,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: AppColor.ink,
    letterSpacing: -0.5,
    height: 1.1,
  );

  static const TextStyle heading = TextStyle(
    fontFamily: serif,
    fontWeight: FontWeight.w500,
    fontSize: 34,
    color: AppColor.ink,
    height: 1.1,
  );

  static const TextStyle body = TextStyle(
    color: AppColor.mutedText,
    fontSize: 14,
    height: 1.5,
  );

  /// Small uppercase label above form fields.
  static const TextStyle fieldLabel = TextStyle(
    color: AppColor.mutedText,
    fontSize: 11,
    letterSpacing: 0.8,
  );

  static const TextStyle button = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w600,
    fontSize: 13,
    letterSpacing: 0.6,
  );

  static final ThemeData theme = ThemeData(
    fontFamily: sans,
    scaffoldBackgroundColor: AppColor.sand,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.bronze,
      primary: AppColor.ink,
      onPrimary: AppColor.cream,
      surface: AppColor.page,
      onSurface: AppColor.ink,
      error: AppColor.error,
    ),
  );
}
