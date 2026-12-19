#!/usr/bin/env python3
"""Download the official Tanzil Uthmani XML and Quran metadata without editing them.

Run:
  python3 tools/download_tanzil_sources.py

The downloaded source files are kept byte-for-byte as received. This script does
not transform, normalize, split, or rewrite Quran text.
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "raw" / "tanzil"
DOWNLOAD_URL = "https://tanzil.net/pub/download/index.php"
METADATA_URL = "https://tanzil.net/res/text/metadata/quran-data.xml"

FORM = urllib.parse.urlencode({
    "quranType": "uthmani",
    "outType": "xml",
    "marks": "true",
    "sajdah": "true",
    "tatweel": "true",
    "agree": "true",
}).encode("ascii")

NOTICE = """Tanzil Quran Text (Uthmani, Version 1.1)
Copyright (C) 2007-2026 Tanzil Project
License: Creative Commons Attribution 3.0

TERMS OF USE:
- Permission is granted to copy and distribute verbatim copies of this text,
  but CHANGING IT IS NOT ALLOWED.
- This Quran text can be used in any website or application, provided that
  its source (Tanzil Project) is clearly indicated, and a link is made to
  https://tanzil.net to enable users to keep track of changes.
- This copyright notice shall be included in all verbatim copies of the text,
  and shall be reproduced appropriately in all files derived from or
  containing substantial portion of this text.
- Please check updates at https://tanzil.net/updates/

Quran structural metadata:
Source: Tanzil Project
URL: https://tanzil.net/res/text/metadata/quran-data.xml
License: Creative Commons Attribution 3.0
"""


def fetch(url: str, *, data: bytes | None = None) -> bytes:
    request = urllib.request.Request(
        url,
        data=data,
        headers={
            "User-Agent": "Samee-ul-Quran-source-import/1.0",
            "Content-Type": "application/x-www-form-urlencoded",
        } if data is not None else {"User-Agent": "Samee-ul-Quran-source-import/1.0"},
        method="POST" if data is not None else "GET",
    )
    with urllib.request.urlopen(request, timeout=60) as response:
        payload = response.read()
        if response.status != 200:
            raise RuntimeError(f"Download failed: HTTP {response.status} for {url}")
        return payload


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def validate_quran_xml(raw: bytes) -> dict[str, int]:
    root = ET.fromstring(raw)
    surahs = [node for node in root.iter() if node.tag.lower().split("}")[-1] == "sura"]
    ayahs = [node for node in root.iter() if node.tag.lower().split("}")[-1] == "aya"]
    if len(surahs) != 114:
        raise ValueError(f"Expected 114 surahs in Tanzil XML; found {len(surahs)}")
    if len(ayahs) != 6236:
        raise ValueError(f"Expected 6,236 ayahs in Tanzil XML; found {len(ayahs)}")
    return {"surahs": len(surahs), "ayahs": len(ayahs)}


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    quran = fetch(DOWNLOAD_URL, data=FORM)
    metadata = fetch(METADATA_URL)

    counts = validate_quran_xml(quran)
    metadata_root = ET.fromstring(metadata)
    metadata_surahs = [
        node for node in metadata_root.iter()
        if node.tag.lower().split("}")[-1] == "sura"
    ]
    if len(metadata_surahs) != 114:
        raise ValueError(
            f"Expected 114 surah metadata records; found {len(metadata_surahs)}"
        )

    (OUT / "quran-uthmani-v1.1.xml").write_bytes(quran)
    (OUT / "quran-data.xml").write_bytes(metadata)
    (OUT / "TANZIL_NOTICE.txt").write_text(NOTICE, encoding="utf-8")

    manifest = {
        "source": "Tanzil Project",
        "text_version": "Uthmani 1.1",
        "text_url": DOWNLOAD_URL,
        "metadata_url": METADATA_URL,
        "license": "CC BY 3.0",
        "text_must_remain_verbatim": True,
        "validation": counts | {"metadata_surahs": len(metadata_surahs)},
        "sha256": {
            "quran-uthmani-v1.1.xml": sha256(quran),
            "quran-data.xml": sha256(metadata),
        },
    }
    (OUT / "SOURCE_MANIFEST.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
