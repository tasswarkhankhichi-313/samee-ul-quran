import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/src/correction_flow.dart';

void main() {
  const correction = VerifiedCorrection(
    scope: CorrectionScope.ayah,
    referenceText: 'verified reference passage',
    referenceAudioId: 'licensed-audio-ayah-001',
    evidenceId: 'calibrated-engine-result-001',
  );

  test('assesses completed ayah, plays correction, stays silent, then retries', () {
    final flow = CorrectionFlow();
    flow.startListening();
    expect(flow.microphoneShouldBeActive, isTrue);

    flow.finishAyahTake();
    expect(flow.phase, CorrectionPhase.reviewingTake);
    expect(flow.microphoneShouldBeActive, isFalse);

    flow.reportVerifiedCorrection(correction);
    expect(flow.phase, CorrectionPhase.playingCorrection);
    expect(flow.correctionAudioShouldPlay, isTrue);

    flow.correctionAudioFinished();
    expect(flow.phase, CorrectionPhase.awaitingRetry);
    expect(flow.microphoneShouldBeActive, isFalse);
    expect(flow.correctionAudioShouldPlay, isFalse);

    flow.learnerRetryStarted();
    expect(flow.phase, CorrectionPhase.listening);
    expect(flow.microphoneShouldBeActive, isTrue);
  });

  test('accepted completed ayah proceeds to next ayah listening', () {
    final flow = CorrectionFlow();
    flow.startListening();
    flow.finishAyahTake();
    flow.verifiedPassageAccepted();

    expect(flow.phase, CorrectionPhase.listening);
    expect(flow.microphoneShouldBeActive, isTrue);
    expect(flow.currentCorrection, isNull);
  });

  test('rejects correction without traceable evidence or licensed audio', () {
    final flow = CorrectionFlow();
    flow.startListening();
    flow.finishAyahTake();

    expect(
      () => flow.reportVerifiedCorrection(
        const VerifiedCorrection(
          scope: CorrectionScope.word,
          referenceText: 'word',
          referenceAudioId: '',
          evidenceId: 'engine-result',
        ),
      ),
      throwsArgumentError,
    );
    expect(flow.phase, CorrectionPhase.reviewingTake);
  });

  test('uncertain result goes to teacher review, not false correction', () {
    final flow = CorrectionFlow();
    flow.startListening();
    flow.finishAyahTake();
    flow.requestTeacherReview();

    expect(flow.phase, CorrectionPhase.needsTeacher);
    expect(flow.microphoneShouldBeActive, isFalse);
    expect(flow.currentCorrection, isNull);
  });

  test('cannot report a correction before a take is assessed', () {
    final flow = CorrectionFlow();
    flow.startListening();

    expect(
      () => flow.reportVerifiedCorrection(correction),
      throwsStateError,
    );
  });
}
