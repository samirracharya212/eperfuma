import 'package:eperfuma/pages/account_page.dart';
import 'package:eperfuma/pages/home_page.dart';
import 'package:eperfuma/pages/saved_page.dart';
import 'package:eperfuma/pages/shop_page.dart';
import 'package:eperfuma/utils/app_color.dart';
import 'package:eperfuma/utils/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _shopTab = 1;

  int _currentTab = 0;

  void _selectTab(int index) => setState(() => _currentTab = index);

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
      // Keeps each tab's scroll position when switching.
      body: IndexedStack(
        index: _currentTab,
        children: [
          HomePage(onShopAll: () => _selectTab(_shopTab)),
          const ShopPage(),
          const SavedPage(),
          const AccountPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        onTap: _selectTab,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        backgroundColor: AppColor.sand,
        selectedItemColor: AppColor.ink,
        unselectedItemColor: AppColor.mutedText,
        selectedFontSize: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
