/// Orchestration only for the calibrated, whole-ayah feedback engine.
///
/// Quran Lab's documented calibrated flags are computed after a take ends.
/// Do not call this from streaming chunk text or compare decoded text directly
/// with Quran text. Only a validated engine adapter may submit a correction.
enum CorrectionPhase {
  idle,
  listening,
  reviewingTake,
  playingCorrection,
  awaitingRetry,
  needsTeacher,
  completed,
}

enum CorrectionScope { word, phrase, ayah }

class VerifiedCorrection {
  const VerifiedCorrection({
    required this.scope,
    required this.referenceText,
    required this.referenceAudioId,
    required this.evidenceId,
  });

  final CorrectionScope scope;
  final String referenceText;

  /// ID of a licensed, verified reciter recording aligned to this passage.
  final String referenceAudioId;

  /// Traceable result ID from the calibrated feedback engine and its vectors.
  final String evidenceId;

  bool get isUsable =>
      referenceText.trim().isNotEmpty &&
      referenceAudioId.trim().isNotEmpty &&
      evidenceId.trim().isNotEmpty;
}

class CorrectionFlow {
  CorrectionPhase _phase = CorrectionPhase.idle;
  VerifiedCorrection? _currentCorrection;

  CorrectionPhase get phase => _phase;
  VerifiedCorrection? get currentCorrection => _currentCorrection;
  bool get microphoneShouldBeActive => _phase == CorrectionPhase.listening;
  bool get correctionAudioShouldPlay =>
      _phase == CorrectionPhase.playingCorrection;

  void startListening() {
    if (_phase != CorrectionPhase.idle &&
        _phase != CorrectionPhase.awaitingRetry &&
        _phase != CorrectionPhase.needsTeacher) {
      throw StateError('Cannot start listening while flow is $_phase.');
    }
    _currentCorrection = null;
    _phase = CorrectionPhase.listening;
  }

  /// End the current ayah take before running the calibrated assessment.
  void finishAyahTake() {
    if (_phase != CorrectionPhase.listening) {
      throw StateError('An ayah take can only finish while listening.');
    }
    _phase = CorrectionPhase.reviewingTake;
  }

  /// Accept only a traceable result from the official validated adapter.
  void reportVerifiedCorrection(VerifiedCorrection correction) {
    if (_phase != CorrectionPhase.reviewingTake) {
      throw StateError('A correction can only be reported after take assessment.');
    }
    if (!correction.isUsable) {
      throw ArgumentError('Correction evidence and licensed audio are required.');
    }
    _currentCorrection = correction;
    _phase = CorrectionPhase.playingCorrection;
  }

  /// Call after the reference recording finishes. The app then stays silent.
  void correctionAudioFinished() {
    if (_phase != CorrectionPhase.playingCorrection) {
      throw StateError('No correction audio is currently playing.');
    }
    _phase = CorrectionPhase.awaitingRetry;
  }

  /// The learner retries the correction passage; mic becomes active again.
  void learnerRetryStarted() {
    if (_phase != CorrectionPhase.awaitingRetry) {
      throw StateError('The learner can retry only after correction audio.');
    }
    _currentCorrection = null;
    _phase = CorrectionPhase.listening;
  }

  /// The calibrated engine accepted the completed ayah; proceed to next ayah.
  void verifiedPassageAccepted() {
    if (_phase != CorrectionPhase.reviewingTake) {
      throw StateError('A passage can only be accepted after take assessment.');
    }
    _currentCorrection = null;
    _phase = CorrectionPhase.listening;
  }

  /// Uncertain results must never be presented as learner mistakes.
  void requestTeacherReview() {
    if (_phase != CorrectionPhase.reviewingTake) {
      throw StateError('Teacher review can only follow take assessment.');
    }
    _currentCorrection = null;
    _phase = CorrectionPhase.needsTeacher;
  }

  void finishSession() {
    if (_phase == CorrectionPhase.idle ||
        _phase == CorrectionPhase.completed) {
      throw StateError('There is no active session to finish.');
    }
    _currentCorrection = null;
    _phase = CorrectionPhase.completed;
  }
}
