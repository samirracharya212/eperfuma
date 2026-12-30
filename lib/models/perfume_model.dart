import 'package:material_ui/material_ui.dart';

class PerfumeModel {
  const PerfumeModel({
    required this.name,
    required this.price,
    required this.image,
    required this.bottleColor,
  });

  final String name;

  /// Price in rupees.
  final int price;

  /// Asset path of the product photo.
  final String image;

  /// Colour of the drawn bottle, shown when the photo is missing.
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
