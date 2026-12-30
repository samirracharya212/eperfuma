import 'package:eperfuma/data/dummy_perfumes.dart';
import 'package:eperfuma/pages/dashboard_page.dart';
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
  });
}
