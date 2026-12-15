/// Conservative Arabic-script word alignment for recitation transcripts.
///
/// This helper only aligns text when the speech engine actually returns Arabic
/// script. It deliberately does not interpret Latin phonetic tokens or claim
/// Tajweed correctness. A production assessor must validate its own transcript
/// quality and Quran-reference coverage before showing learner feedback.
class ArabicWordAlignment {
  const ArabicWordAlignment._();

  static final RegExp _marks = RegExp(
    r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]',
  );
  static final RegExp _nonArabicSeparators =
      RegExp(r'[^\u0621-\u064A\u066E-\u06D3\u06FA-\u06FF\s]');
  static final RegExp _spaces = RegExp(r'\s+');

  /// Removes tashkeel, Quranic annotation marks and tatweel for comparison.
  static String normalize(String value) {
    return value
        .replaceAll('\u0640', '')
        .replaceAll(_marks, '')
        .replaceAll(_nonArabicSeparators, ' ')
        .replaceAll(_spaces, ' ')
        .trim();
  }

  /// Returns a conservative sequential alignment of Arabic transcript words.
  ///
  /// Words are matched in order. Unmatched transcript tokens are not silently
  /// treated as correct. This is text alignment only, not pronunciation or
  /// Tajweed assessment.
  static List<WordMatch> align({
    required String referenceAyah,
    required String recognizedArabicText,
  }) {
    final reference = normalize(referenceAyah)
        .split(' ')
        .where((word) => word.isNotEmpty)
        .toList(growable: false);
    final heard = normalize(recognizedArabicText)
        .split(' ')
        .where((word) => word.isNotEmpty)
        .toList(growable: false);

    if (reference.isEmpty || heard.isEmpty) return const <WordMatch>[];

    var cursor = 0;
    final results = <WordMatch>[];
    for (final expected in reference) {
      var foundAt = -1;
      for (var i = cursor; i < heard.length; i++) {
        if (heard[i] == expected) {
          foundAt = i;
          break;
        }
      }
      if (foundAt >= 0) {
        results.add(WordMatch(
          referenceWord: expected,
          recognizedWord: heard[foundAt],
          status: WordMatchStatus.matched,
        ));
        cursor = foundAt + 1;
      } else {
        results.add(WordMatch(
          referenceWord: expected,
          recognizedWord: null,
          status: WordMatchStatus.unmatched,
        ));
      }
    }
    return List<WordMatch>.unmodifiable(results);
  }
}

enum WordMatchStatus { matched, unmatched }

class WordMatch {
  const WordMatch({
    required this.referenceWord,
    required this.recognizedWord,
    required this.status,
  });

  final String referenceWord;
  final String? recognizedWord;
  final WordMatchStatus status;

  bool get isMatched => status == WordMatchStatus.matched;
}
