import 'package:eperfuma/data/dummy_perfumes.dart';
import 'package:eperfuma/pages/dashboard_page.dart';
import 'package:eperfuma/pages/login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('prices are formatted with thousands separators', () {
    expect(nauticaVoyage.formattedPrice, 'Rs 5,500');
    expect(bleuDeChanel.formattedPrice, 'Rs 21,400');
  });

  testWidgets('home tab shows dummy perfumes', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Bestsellers'), findsOneWidget);
    expect(find.text('Valentino'), findsOneWidget);
    expect(find.text('Rs 15,700'), findsOneWidget);
  });

  testWidgets('shop button opens the shop tab', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    final shopAll = find.text('SHOP ALL PERFUMES');
    await tester.ensureVisible(shopAll);
    await tester.pumpAndSettle();
    await tester.tap(shopAll);
    await tester.pumpAndSettle();

    expect(find.text('Versace Eros'), findsOneWidget);
    expect(find.text('Bestsellers'), findsNothing);
  });

  testWidgets('bottom navigation switches tabs and signs out', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();
    expect(find.text('Nautica Voyage'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SIGN OUT'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(DashboardPage), findsNothing);
  });
}
