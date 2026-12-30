import 'package:eperfuma/data/dummy_perfumes.dart';
import 'package:eperfuma/pages/account_page.dart';
import 'package:eperfuma/pages/dashboard_page.dart';
import 'package:eperfuma/pages/home_page.dart';
import 'package:eperfuma/pages/saved_page.dart';
import 'package:eperfuma/pages/shop_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('prices are formatted with thousands separators', () {
    expect(nauticaVoyage.formattedPrice, 'Rs 5,500');
    expect(bleuDeChanel.formattedPrice, 'Rs 21,400');
  });

  testWidgets('home page shows dummy perfumes', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Bestsellers'), findsOneWidget);
    expect(find.text('Valentino'), findsOneWidget);
    expect(find.text('Rs 15,700'), findsOneWidget);
    expect(find.text('More perfumes'), findsOneWidget);
    for (final perfume in allPerfumes) {
      expect(find.text(perfume.name), findsWidgets);
    }
  });

  testWidgets('shop button opens the shop tab', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    final shopAll = find.text('SHOP ALL PERFUMES');
    await tester.ensureVisible(shopAll);
    await tester.pumpAndSettle();
    await tester.tap(shopAll);
    await tester.pumpAndSettle();

    expect(find.byType(ShopPage), findsOneWidget);
    expect(find.text('Bestsellers'), findsNothing);
  });

  testWidgets('bottom navigation switches tabs', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    for (final (label, page) in [
      ('Shop', ShopPage),
      ('Saved', SavedPage),
      ('Account', AccountPage),
      ('Home', HomePage),
    ]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.byType(page), findsOneWidget);
    }
  });
}
