import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/services/arabic_word_alignment.dart';

void main() {
  group('ArabicWordAlignment', () {
    test('normalizes tashkeel and tatweel', () {
      expect(ArabicWordAlignment.normalize('بِسْمِ اللّٰهِ'),
          ArabicWordAlignment.normalize('بسم الله'));
      expect(ArabicWordAlignment.normalize('الرَّحْمَٰن'), 'الرحمن');
    });

    test('aligns matching Arabic words in sequence', () {
      final matches = ArabicWordAlignment.align(
        referenceAyah: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
        recognizedArabicText: 'بسم الله الرحمن الرحيم',
      );

      expect(matches, hasLength(4));
      expect(matches.every((match) => match.isMatched), isTrue);
    });

    test('marks a missing word as unmatched without shifting later words', () {
      final matches = ArabicWordAlignment.align(
        referenceAyah: 'قل هو الله احد',
        recognizedArabicText: 'قل الله احد',
      );

      expect(matches.map((match) => match.isMatched).toList(),
          <bool>[true, false, true, true]);
    });

    test('returns no alignment for empty or non-Arabic transcript', () {
      expect(
        ArabicWordAlignment.align(
          referenceAyah: 'بسم الله',
          recognizedArabicText: 'bismillah',
        ),
        isEmpty,
      );
    });
  });
}
