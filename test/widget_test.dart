import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/main.dart';

void main() {
  testWidgets('shows the initial Samee-ul-Quran listening screen', (tester) async {
    await tester.pumpWidget(const SameeUlQuranApp());

    expect(find.text('سمیع القرآن'), findsOneWidget);
    expect(find.text('اپنی تلاوت شروع کریں'), findsOneWidget);
    expect(find.textContaining('خودکار شناخت یا اصلاح'), findsOneWidget);
  });
}
