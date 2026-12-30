import 'package:eperfuma/pages/home_page.dart';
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
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 20,
        title: Text('ePerfuma', style: AppTheme.logo.copyWith(fontSize: 26)),
      ),
      body: const HomePage(),
    );
  }
}
