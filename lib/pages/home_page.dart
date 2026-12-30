import 'package:eperfuma/data/dummy_perfumes.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/widgets/my_button_widget.dart';
import 'package:eperfuma/widgets/perfume_grid_widget.dart';
import 'package:eperfuma/widgets/perfume_image_widget.dart';
import 'package:material_ui/material_ui.dart';

/// The Home tab of the dashboard.
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onShopAll});

  final VoidCallback onShopAll;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: AppColor.sand,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          text: 'Scents that sit\n',
                          children: [
                            TextSpan(
                              text: 'close to the skin.',
                              style: TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ],
                        ),
                        style: AppTheme.heading,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Small-batch eau de parfum, made in 30, 50 and 100 ml.',
                        style: AppTheme.body,
                      ),
                    ],
                  ),
                ),
                const PerfumeImageWidget(perfume: sauvage, height: 300),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: MyButtonWidget(
                    text: 'Shop all perfumes',
                    onPressed: onShopAll,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bestsellers',
                  style: AppTheme.heading.copyWith(fontSize: 26),
                ),
                const SizedBox(height: 14),
                const PerfumeGridWidget(perfumes: bestsellers),
                const SizedBox(height: 20),
                const _FeaturedCard(),
                const SizedBox(height: 28),
                Text(
                  'More perfumes',
                  style: AppTheme.heading.copyWith(fontSize: 26),
                ),
                const SizedBox(height: 14),
                const PerfumeGridWidget(perfumes: morePerfumes),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColor.card,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nauticaVoyage.name,
                    style: AppTheme.heading.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: 4),
                  Text(nauticaVoyage.formattedPrice, style: AppTheme.body),
                ],
              ),
            ),
          ),
          const Expanded(
            child: PerfumeImageWidget(perfume: nauticaVoyage, height: 170),
          ),
        ],
      ),
    );
  }
}
