import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/main.dart';

void main() {
  test('Tanzil Juz 1 asset has all 148 ayahs and its original notice', () async {
    final raw = await rootBundle.loadString('assets/quran/juz1_uthmani.txt');
    final ayahs = raw.split('\\n').map((line) => line.trim())
        .where((line) => line.isNotEmpty && !line.startsWith('#')).toList();
    expect(ayahs, hasLength(148));
    expect(ayahs.first, 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ');
    expect(ayahs.last, contains('تِلْكَ أُمَّةٌ قَدْ خَلَتْ'));
    expect(raw, contains('Tanzil Quran Text (Uthmani, Version 1.1)'));
    expect(raw, contains('License: Creative Commons Attribution 3.0'));
  });

  testWidgets('shows the supplied splash and exact dashboard artwork',
      (tester) async {
    await tester.pumpWidget(const SameeUlQuranApp());

    // The supplied splash is a single full-screen artwork, not separate text.
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/splash_reference.jpg',
      ),
      findsOneWidget,
    );

    // Advance through the splash transition to the dashboard.
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump();

    // The dashboard is also rendered from the approved reference artwork.
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/dashboard_reference.jpg',
      ),
      findsOneWidget,
    );
  });
}
