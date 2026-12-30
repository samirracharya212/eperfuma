import 'package:material_ui/material_ui.dart';

class PerfumeModel {
  const PerfumeModel({
    required this.name,
    required this.price,
    required this.bottleColor,
  });

  final String name;

  /// Price in rupees.
  final int price;

  /// Colour of the placeholder bottle, until product photos are added.
  final Color bottleColor;

  /// The price with thousands separators, e.g. "Rs 21,400".
  String get formattedPrice {
    final digits = price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+$)'),
      (_) => ',',
    );
    return 'Rs $digits';
  }
}
