import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/main.dart';

void main() {
  test('Tanzil Juz 1 asset has all 148 ayahs and its original notice', () async {
    final raw = await rootBundle.loadString('assets/quran/juz1_uthmani.txt');
    final ayahs = raw.split('\n').map((line) => line.trim())
        .where((line) => line.isNotEmpty && !line.startsWith('#')).toList();
    expect(ayahs, hasLength(148));
    expect(ayahs.first, 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ');
    expect(ayahs.last, contains('تِلْكَ أُمَّةٌ قَدْ خَلَتْ'));
    expect(raw, contains('Tanzil Quran Text (Uthmani, Version 1.1)'));
    expect(raw, contains('License: Creative Commons Attribution 3.0'));
  });

  test('full Tanzil corpus contains 114 surahs and 6,236 ayahs', () async {
    final raw = await rootBundle.loadString(
      'assets/quran/quran-uthmani-v1.1.txt',
    );
    final metadataRaw = await rootBundle.loadString(
      'assets/quran/surah_metadata.json',
    );
    final metadata = jsonDecode(metadataRaw) as Map<String, dynamic>;
    final surahs = (metadata['surahs'] as List).cast<Map<String, dynamic>>();
    final counts = <int, int>{};
    final seen = <String>{};
    for (final line in raw.split('\\n')) {
      if (line.isEmpty || line.startsWith('#')) continue;
      final parts = line.split('|');
      expect(parts.length, greaterThanOrEqualTo(3));
      final surah = int.parse(parts[0]);
      final ayah = int.parse(parts[1]);
      expect(seen.add('$surah:$ayah'), isTrue);
      counts[surah] = (counts[surah] ?? 0) + 1;
      expect(parts.sublist(2).join('|'), isNotEmpty);
    }
    expect(surahs, hasLength(114));
    expect(counts.length, 114);
    expect(counts.values.fold<int>(0, (a, b) => a + b), 6236);
    for (final surah in surahs) {
      expect(counts[surah['number']], surah['ayahCount']);
    }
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
