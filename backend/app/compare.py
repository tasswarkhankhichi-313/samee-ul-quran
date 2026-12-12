"""Text comparison baseline for recognized Quran recitation.

This module compares text supplied by a speech-recognition component with a
verified reference passage. It does not listen to audio and does not assess
Tajweed, makharij, or recitation correctness.
"""
import re
import unicodedata
from difflib import SequenceMatcher


_DIACRITICS = re.compile(r"[\u064B-\u065F\u0670\u06D6-\u06ED]")
_ALEF_VARIANTS = str.maketrans({"أ": "ا", "إ": "ا", "آ": "ا", "ٱ": "ا"})
_ALEF_MAQSURA = str.maketrans({"ى": "ي"})


def normalize_arabic(text: str) -> list[str]:
    """Normalize common Arabic orthographic marks for approximate word matching."""
    text = unicodedata.normalize("NFC", text)
    text = _DIACRITICS.sub("", text)
    text = text.translate(_ALEF_VARIANTS).translate(_ALEF_MAQSURA)
    text = text.replace("ـ", "")
    return re.findall(r"[\u0621-\u064A]+", text)


def compare_recitation(reference_text: str, recognized_text: str) -> dict:
    """Return a cautious word-level comparison; not a religious ruling."""
    reference = normalize_arabic(reference_text)
    recognized = normalize_arabic(recognized_text)

    if not reference:
        raise ValueError("Reference text must contain Arabic words.")
    if not recognized:
        return {
            "status": "repeat",
            "message": "No recognizable Arabic words were supplied. Please repeat.",
            "reference_words": len(reference),
            "recognized_words": 0,
            "issues": [{"type": "not_recognized", "reference": reference, "recognized": []}],
        }

    # A pure permutation is reported as an order difference rather than a
    # misleading insertion/deletion pair. This is still text-only triage.
    if reference != recognized and sorted(reference) == sorted(recognized):
        return {
            "status": "needs_review",
            "message": "The supplied words appear in a different order. A qualified teacher must verify.",
            "reference_words": len(reference),
            "recognized_words": len(recognized),
            "issues": [{
                "type": "order",
                "reference": reference,
                "recognized": recognized,
            }],
        }

    matcher = SequenceMatcher(a=reference, b=recognized, autojunk=False)
    issues = []
    for tag, i1, i2, j1, j2 in matcher.get_opcodes():
        if tag == "equal":
            continue
        if tag == "delete":
            issue_type = "omission"
        elif tag == "insert":
            issue_type = "addition"
        else:
            issue_type = "substitution"
        issues.append({
            "type": issue_type,
            "reference": reference[i1:i2],
            "recognized": recognized[j1:j2],
        })

    return {
        "status": "needs_review" if issues else "text_match",
        "message": (
            "Possible word differences found. A qualified teacher should verify them."
            if issues else
            "The supplied word sequence matches after basic text normalization. "
            "This does not confirm Tajweed or pronunciation."
        ),
        "reference_words": len(reference),
        "recognized_words": len(recognized),
        "issues": issues,
    }
