import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/main.dart';

void main() {
  testWidgets('shows the spiritual seven-card Quran dashboard', (tester) async {
    await tester.pumpWidget(const SameeUlQuranApp());
    expect(find.text('SAMEE-UL-QURAN'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    expect(find.text('آپ کی قرآنی منزل'), findsOneWidget);
    expect(find.text('حفظ سنائیں'), findsOneWidget);
    expect(find.text('قرآن پڑھیں'), findsOneWidget);
    expect(find.text('سبق دہرائیں'), findsOneWidget);
    expect(find.text('ترجمہ و تفسیر'), findsOneWidget);
    expect(find.text('کارکردگی رپورٹ'), findsOneWidget);
    expect(find.text('استاد کا حصہ'), findsOneWidget);

    // The settings tile is below the two-row grid and may be lazily built
    // only after the dashboard is scrolled.
    await tester.scrollUntilVisible(
      find.text('ترتیبات'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('ترتیبات'), findsOneWidget);
  });
}
