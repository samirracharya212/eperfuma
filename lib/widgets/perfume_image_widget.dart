import 'package:eperfuma/models/perfume_model.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:material_ui/material_ui.dart';

/// A perfume's photo, or a simple bottle drawing if the photo is missing.
class PerfumeImageWidget extends StatelessWidget {
  const PerfumeImageWidget({
    super.key,
    required this.perfume,
    required this.height,
  });

  final PerfumeModel perfume;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      perfume.image,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      semanticLabel: perfume.name,
      errorBuilder: (_, _, _) => _buildBottle(),
    );
  }

  Widget _buildBottle() {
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
              color: perfume.bottleColor,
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
