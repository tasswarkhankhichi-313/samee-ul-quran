/// Safe orchestration contract for Samee-ul-Quran's future calibrated feedback engine.
///
/// This class does NOT detect mistakes. Only a validated engine adapter may
/// submit a [VerifiedCorrection]. Never feed raw ASR transcript differences
/// into [reportVerifiedCorrection].
enum CorrectionPhase {
  idle,
  listening,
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

  /// ID for a licensed, verified recording of the exact correction passage.
  final String referenceAudioId;

  /// Traceable result ID from the calibrated feedback engine.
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

  /// Accepts only a complete, traceable correction from a validated adapter.
  /// This is a gate, not a substitute for the official calibration algorithm.
  void reportVerifiedCorrection(VerifiedCorrection correction) {
    if (_phase != CorrectionPhase.listening) {
      throw StateError('Corrections can only be reported while listening.');
    }
    if (!correction.isUsable) {
      throw ArgumentError('Correction evidence and licensed audio are required.');
    }
    _currentCorrection = correction;
    _phase = CorrectionPhase.playingCorrection;
  }

  /// Call only after the reference audio has finished. The app must then be
  /// silent and wait for the learner; it must not keep speaking over them.
  void correctionAudioFinished() {
    if (_phase != CorrectionPhase.playingCorrection) {
      throw StateError('No correction audio is currently playing.');
    }
    _phase = CorrectionPhase.awaitingRetry;
  }

  /// Learner retry begins; microphone becomes active again.
  void learnerRetryStarted() {
    if (_phase != CorrectionPhase.awaitingRetry) {
      throw StateError('The learner can retry only after correction audio.');
    }
    _phase = CorrectionPhase.listening;
  }

  /// Called only when the calibrated engine confirms the selected passage.
  /// The session remains in listening mode for the next ayah.
  void verifiedPassageAccepted() {
    if (_phase != CorrectionPhase.listening) {
      throw StateError('A passage can only be accepted while listening.');
    }
    _currentCorrection = null;
  }

  /// Uncertain recognition must never be presented as a learner mistake.
  /// Pause the automated judgment and request a teacher/retry decision.
  void requestTeacherReview() {
    if (_phase != CorrectionPhase.listening) {
      throw StateError('Teacher review can only be requested while listening.');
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
