import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.page,
      appBar: AppBar(
        backgroundColor: AppColor.sand,
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Text('ePerfuma', style: AppTheme.logo.copyWith(fontSize: 26)),
      ),
      body: const Center(
        child: Text('Dashboard', style: AppTheme.heading),
      ),
    );
  }
}
