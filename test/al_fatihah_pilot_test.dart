import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/services/arabic_word_alignment.dart';

/// Regression tests for the seven canonical Al-Fatihah ayahs bundled with the
/// app. These tests validate text alignment only; they do not assess audio,
/// pronunciation, makharij or Tajweed.
void main() {
  late Map<int, String> fatihah;

  setUpAll(() {
    final source = File('assets/quran/quran-uthmani-v1.1.txt');
    expect(source.existsSync(), isTrue,
        reason: 'The canonical bundled Quran text asset must be present.');

    fatihah = <int, String>{};
    for (final line in source.readAsLinesSync()) {
      final fields = line.split('|');
      if (fields.length == 3 && fields[0] == '1') {
        final ayahNumber = int.parse(fields[1]);
        fatihah[ayahNumber] = fields[2];
      }
    }
  });

  group('Al-Fatihah pilot reference coverage', () {
    test('loads exactly seven numbered ayahs from the bundled Quran source', () {
      expect(fatihah.keys.toList()..sort(), <int>[1, 2, 3, 4, 5, 6, 7]);
      expect(fatihah.values.every((text) => text.trim().isNotEmpty), isTrue);
    });

    test('each canonical ayah aligns completely with its own text', () {
      for (var ayah = 1; ayah <= 7; ayah++) {
        final matches = ArabicWordAlignment.align(
          referenceAyah: fatihah[ayah]!,
          recognizedArabicText: fatihah[ayah]!,
        );

        expect(matches, isNotEmpty, reason: 'Ayah 1:$ayah should have words.');
        expect(
          matches.every((match) => match.isMatched),
          isTrue,
          reason: 'Canonical text should align fully for ayah 1:$ayah.',
        );
      }
    });

    test('a deliberately omitted word is not silently marked as matched', () {
      final reference = fatihah[1]!;
      final words = ArabicWordAlignment.normalize(reference).split(' ');
      expect(words.length, greaterThan(1));

      final heard = words.where((word) => word != words[1]).join(' ');
      final matches = ArabicWordAlignment.align(
        referenceAyah: reference,
        recognizedArabicText: heard,
      );

      expect(matches, hasLength(words.length));
      expect(matches.where((match) => !match.isMatched), hasLength(1));
      expect(matches[1].referenceWord, words[1]);
    });

    test('a substituted word remains unmatched in the reference position', () {
      final reference = fatihah[1]!;
      final words = ArabicWordAlignment.normalize(reference).split(' ');
      final heard = <String>[...words];
      heard[1] = 'اختبار';
      final matches = ArabicWordAlignment.align(
        referenceAyah: reference,
        recognizedArabicText: heard.join(' '),
      );

      expect(matches, hasLength(words.length));
      expect(matches[1].isMatched, isFalse);
    });

    test('empty or non-Arabic recognition produces no correction verdict', () {
      for (final transcript in <String>['', 'bismillah ir rahman ir rahim']) {
        expect(
          ArabicWordAlignment.align(
            referenceAyah: fatihah[1]!,
            recognizedArabicText: transcript,
          ),
          isEmpty,
        );
      }
    });
  });
}
