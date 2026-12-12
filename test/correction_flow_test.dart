import 'package:flutter_test/flutter_test.dart';
import 'package:samee_ul_quran/src/correction_flow.dart';

void main() {
  const correction = VerifiedCorrection(
    scope: CorrectionScope.ayah,
    referenceText: 'verified reference passage',
    referenceAudioId: 'licensed-audio-ayah-001',
    evidenceId: 'calibrated-engine-result-001',
  );

  test('plays verified correction, becomes silent, then listens to retry', () {
    final flow = CorrectionFlow();

    flow.startListening();
    expect(flow.microphoneShouldBeActive, isTrue);

    flow.reportVerifiedCorrection(correction);
    expect(flow.phase, CorrectionPhase.playingCorrection);
    expect(flow.microphoneShouldBeActive, isFalse);
    expect(flow.correctionAudioShouldPlay, isTrue);

    flow.correctionAudioFinished();
    expect(flow.phase, CorrectionPhase.awaitingRetry);
    expect(flow.microphoneShouldBeActive, isFalse);
    expect(flow.correctionAudioShouldPlay, isFalse);

    flow.learnerRetryStarted();
    expect(flow.phase, CorrectionPhase.listening);
    expect(flow.microphoneShouldBeActive, isTrue);
  });

  test('continues listening after a verified passage is accepted', () {
    final flow = CorrectionFlow();
    flow.startListening();

    flow.verifiedPassageAccepted();

    expect(flow.phase, CorrectionPhase.listening);
    expect(flow.microphoneShouldBeActive, isTrue);
    expect(flow.currentCorrection, isNull);
  });

  test('rejects correction without traceable evidence or reference audio', () {
    final flow = CorrectionFlow();
    flow.startListening();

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
    expect(flow.phase, CorrectionPhase.listening);
  });

  test('uncertain result goes to teacher review, not false correction', () {
    final flow = CorrectionFlow();
    flow.startListening();

    flow.requestTeacherReview();

    expect(flow.phase, CorrectionPhase.needsTeacher);
    expect(flow.microphoneShouldBeActive, isFalse);
    expect(flow.currentCorrection, isNull);
  });

  test('cannot report an error when microphone is not listening', () {
    final flow = CorrectionFlow();

    expect(
      () => flow.reportVerifiedCorrection(correction),
      throwsStateError,
    );
  });
}
