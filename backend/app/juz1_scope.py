"""Canonical scope metadata for the first-juz reference audit.

This is an index of ayah identifiers only. It deliberately contains no Quran
text, phonetic transcription, tajweed ruling, or reciter audio.
"""
from dataclasses import dataclass


@dataclass(frozen=True, order=True)
class AyahId:
    surah: int
    ayah: int


def juz_one_ayah_ids() -> tuple[AyahId, ...]:
    """Return Juz 1 scope: Al-Fatihah 1:1-7 and Al-Baqarah 2:1-141."""
    return tuple(
        [AyahId(1, ayah) for ayah in range(1, 8)]
        + [AyahId(2, ayah) for ayah in range(1, 142)]
    )


JUZ_ONE_AYAH_COUNT = 148
