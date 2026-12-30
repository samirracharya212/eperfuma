import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

/// A simple bottle drawing shown in place of a product photo.
class PerfumeImageWidget extends StatelessWidget {
  const PerfumeImageWidget({
    super.key,
    required this.bottleColor,
    required this.height,
  });

  final Color bottleColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final bottle = height * 0.7;
    return Container(
      height: height,
      width: double.infinity,
      color: AppColor.card,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: bottle * 0.24,
            width: bottle * 0.26,
            color: AppColor.ink,
          ),
          Container(
            height: bottle * 0.05,
            width: bottle * 0.18,
            color: AppColor.bronze,
          ),
          Container(
            height: bottle * 0.71,
            width: bottle * 0.62,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bottleColor,
              borderRadius: BorderRadius.circular(bottle * 0.06),
            ),
            child: Container(
              height: bottle * 0.2,
              width: bottle * 0.38,
              color: AppColor.cream.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
