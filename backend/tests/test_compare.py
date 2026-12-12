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



def test_substitution_is_reported_for_teacher_review():
    result = compare_recitation("الحمد لله رب العالمين", "الحمد لله الرحمن العالمين")
    assert result["status"] == "needs_review"
    assert any(issue["type"] == "substitution" for issue in result["issues"])


def test_addition_is_reported_for_teacher_review():
    result = compare_recitation("الحمد لله رب العالمين", "الحمد لله رب الكريم العالمين")
    assert result["status"] == "needs_review"
    assert any(issue["type"] == "addition" for issue in result["issues"])


def test_reordered_words_are_reported_separately():
    result = compare_recitation("الحمد لله رب العالمين", "الحمد لله العالمين رب")
    assert result["status"] == "needs_review"
    assert len(result["issues"]) == 1
    assert result["issues"][0]["type"] == "order"


def test_text_match_does_not_claim_tajweed_correctness():
    result = compare_recitation("الحمد لله", "الْحَمْدُ لِلَّهِ")
    assert result["status"] == "text_match"
    assert "does not confirm Tajweed" in result["message"]
