import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/main.dart';

void main() {
  testWidgets('shows the spiritual seven-card Quran dashboard', (tester) async {
    await tester.pumpWidget(const SameeUlQuranApp());

    expect(find.text('آپ کی قرآنی منزل'), findsOneWidget);
    expect(find.text('حفظ سنائیں'), findsOneWidget);
    expect(find.text('قرآن پڑھیں'), findsOneWidget);
    expect(find.text('سبق دہرائیں'), findsOneWidget);
    expect(find.text('ترجمہ و تفسیر'), findsOneWidget);
    expect(find.text('کارکردگی رپورٹ'), findsOneWidget);
    expect(find.text('استاد کا حصہ'), findsOneWidget);
    expect(find.text('ترتیبات'), findsWidgets);
  });
}
