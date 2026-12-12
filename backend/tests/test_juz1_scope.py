from app.juz1_scope import JUZ_ONE_AYAH_COUNT, AyahId, juz_one_ayah_ids


def test_juz_one_scope_has_exactly_148_ayah_ids():
    ids = juz_one_ayah_ids()
    assert len(ids) == JUZ_ONE_AYAH_COUNT
    assert len(set(ids)) == JUZ_ONE_AYAH_COUNT


def test_juz_one_scope_starts_and_ends_at_expected_ayahs():
    ids = juz_one_ayah_ids()
    assert ids[0] == AyahId(1, 1)
    assert ids[6] == AyahId(1, 7)
    assert ids[7] == AyahId(2, 1)
    assert ids[-1] == AyahId(2, 141)


def test_juz_one_scope_does_not_include_adjacent_ayahs():
    ids = set(juz_one_ayah_ids())
    assert AyahId(1, 8) not in ids
    assert AyahId(2, 142) not in ids
