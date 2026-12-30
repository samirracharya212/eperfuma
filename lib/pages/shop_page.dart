import 'package:eperfuma/data/dummy_perfumes.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/widgets/perfume_grid_widget.dart';
import 'package:material_ui/material_ui.dart';

/// The Shop tab of the dashboard.
class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Shop', style: AppTheme.heading),
          SizedBox(height: 16),
          PerfumeGridWidget(perfumes: allPerfumes),
        ],
      ),
    );
  }
}
