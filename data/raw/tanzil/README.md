# Tanzil source staging

Run `python3 tools/download_tanzil_sources.py` from the repository root to
download the official Uthmani XML and Quran structural metadata.

The script:
- downloads from Tanzil's official endpoints;
- validates that the text contains 114 surahs and 6,236 ayahs;
- validates that metadata contains 114 surah records;
- preserves both downloaded XML files byte-for-byte;
- records SHA-256 hashes and source details;
- writes the required attribution notice.

The downloaded files are generated locally and are intentionally not committed
by the source-import script. Review the generated manifest and licence notice
before any data is copied into Flutter assets. Never normalize, strip marks,
reorder, correct, or otherwise alter the canonical Quran text.

Sources:
- https://tanzil.net/download/
- https://tanzil.net/docs/Text_License
- https://tanzil.net/res/text/metadata/quran-data.xml
