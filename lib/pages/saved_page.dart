import 'package:eperfuma/data/dummy_perfumes.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:eperfuma/widgets/perfume_grid_widget.dart';
import 'package:material_ui/material_ui.dart';

/// The Saved tab of the dashboard.
class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Saved', style: AppTheme.heading),
          SizedBox(height: 16),
          PerfumeGridWidget(perfumes: savedPerfumes),
        ],
      ),
    );
  }
}
