from app.compare import compare_recitation, normalize_arabic


def test_normalization_removes_diacritics_and_alef_variants():
    assert normalize_arabic("إِنَّ اللَّهَ") == ["ان", "الله"]


def test_matching_text_returns_no_issues():
    result = compare_recitation("الحمد لله رب العالمين", "الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ")
    assert result["status"] == "text_match"
    assert result["issues"] == []


def test_omission_is_reported():
    result = compare_recitation("الحمد لله رب العالمين", "الحمد لله العالمين")
    assert result["status"] == "needs_review"
    assert any(issue["type"] == "omission" for issue in result["issues"])


def test_empty_recognition_requests_repeat():
    result = compare_recitation("الحمد لله", "")
    assert result["status"] == "repeat"
