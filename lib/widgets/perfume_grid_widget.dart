import 'package:eperfuma/models/perfume_model.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/widgets/perfume_image_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Perfumes in two columns, each with an image, name and price.
class PerfumeGridWidget extends StatelessWidget {
  const PerfumeGridWidget({super.key, required this.perfumes});

  final List<PerfumeModel> perfumes;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        for (var i = 0; i < perfumes.length; i += 2)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Expanded(child: _PerfumeCard(perfumes[i])),
              Expanded(
                child: i + 1 < perfumes.length
                    ? _PerfumeCard(perfumes[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
      ],
    );
  }
}

class _PerfumeCard extends StatelessWidget {
  const _PerfumeCard(this.perfume);

  final PerfumeModel perfume;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PerfumeImageWidget(bottleColor: perfume.bottleColor, height: 190),
        const SizedBox(height: 10),
        Text(perfume.name, style: AppTheme.heading.copyWith(fontSize: 20)),
        const SizedBox(height: 2),
        Text(perfume.formattedPrice, style: AppTheme.body),
      ],
    );
  }
}
