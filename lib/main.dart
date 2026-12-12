import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:quranlab_tajweedformer/quranlab_tajweedformer.dart';

const _background = Color(0xFF071F22);
const _surface = Color(0xFF10383A);
const _teal = Color(0xFF75D6C5);
const _gold = Color(0xFFD8B76A);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SameeUlQuranApp());
}

class SameeUlQuranApp extends StatelessWidget {
  const SameeUlQuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'سمیع القرآن',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _background,
        colorScheme: const ColorScheme.dark(
          primary: _teal,
          secondary: _gold,
          surface: _surface,
        ),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF145052), _background, Color(0xFF061719)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 116,
                    height: 116,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _gold.withValues(alpha: 0.10),
                      border: Border.all(color: _gold, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: _gold.withValues(alpha: 0.12),
                          blurRadius: 28,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/samee_ul_quran_icon.png',
                        width: 108,
                        height: 108,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'سَمِیعُ الْقُرآن',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFFFE8A8),
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'SAMEE-UL-QURAN',
                    style: TextStyle(
                      color: _teal,
                      fontSize: 14,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'قرآن سننے اور حفظ میں معاون ایک مفت خدمت',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.8,
                    ),
                  ),
                  const SizedBox(height: 48),
                  const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _gold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'صدقۂ جاریہ',
                    style: TextStyle(color: _gold, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  void _openListening(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ListeningHomePage()),
    );
  }

  void _comingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature — یہ حصہ اگلے مرحلے میں تیار ہوگا۔'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _surface,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF064B49), Color(0xFF062B2D), Color(0xFF03191B)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxHeight < 760;
              return ListView(
                padding: EdgeInsets.fromLTRB(16, compact ? 8 : 12, 16, 18),
                children: [
                  Container(
                    padding: EdgeInsets.fromLTRB(16, compact ? 12 : 18, 16, compact ? 12 : 18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: _gold.withValues(alpha: .8), width: 1.4),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF12635D), Color(0xFF073638), Color(0xFF062528)],
                      ),
                      boxShadow: [
                        BoxShadow(color: const Color(0xFF00D9C1).withValues(alpha: .16),
                          blurRadius: 22, spreadRadius: 1),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.nightlight_round, color: Color(0xFFFFD978), size: 25),
                        const SizedBox(height: 2),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.asset(
                            'assets/images/samee_ul_quran_icon.png',
                            width: 76,
                            height: 76,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text('سَمِیعُ الْقُرآن',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Color(0xFFFFE6A0), fontSize: 29,
                            fontWeight: FontWeight.bold, shadows: [Shadow(color: Colors.black54, blurRadius: 8)])),
                        const SizedBox(height: 3),
                        const Text('SAMEE-UL-QURAN',
                          style: TextStyle(color: Color(0xFFFFD978), letterSpacing: 2.5,
                            fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: _gold.withValues(alpha: .85)),
                            color: const Color(0xFF0A4947),
                          ),
                          child: const Text('قرآن سنیں، سیکھیں اور حفظ میں معاون',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFFFFE6A0), fontSize: 14,
                              fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: compact ? 12 : 18),
                  Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      const Expanded(child: Text('آپ کی قرآنی منزل',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Color(0xFFFFE6A0), fontSize: 20,
                          fontWeight: FontWeight.bold))),
                      Container(width: 46, height: 1.5, color: _gold),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 9),
                        child: Text('پہلا پارہ', style: TextStyle(color: _teal, fontSize: 13)),
                      ),
                      Container(width: 46, height: 1.5, color: _gold),
                    ],
                  ),
                  SizedBox(height: compact ? 10 : 14),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 11,
                    mainAxisSpacing: 11,
                    childAspectRatio: compact ? 1.32 : 1.18,
                    children: [
                      _DashboardTile(icon: Icons.graphic_eq_rounded, title: 'حفظ سنائیں',
                        subtitle: 'اپنی تلاوت سنوائیں اور مشق کریں', accent: _teal,
                        onTap: () => _openListening(context)),
                      _DashboardTile(icon: Icons.menu_book_rounded, title: 'قرآن پڑھیں',
                        subtitle: 'پارہ، سورت اور آیات', accent: _gold,
                        onTap: () => _comingSoon(context, 'قرآن پڑھیں')),
                      _DashboardTile(icon: Icons.repeat_rounded, title: 'سبق دہرائیں',
                        subtitle: 'سبق، سبقی اور منزل', accent: const Color(0xFF9ED6B2),
                        onTap: () => _comingSoon(context, 'سبق دہرائیں')),
                      _DashboardTile(icon: Icons.auto_stories_rounded, title: 'ترجمہ و تفسیر',
                        subtitle: 'مستند سنی مصادر', accent: const Color(0xFFE7C78A),
                        onTap: () => _comingSoon(context, 'ترجمہ و تفسیر')),
                      _DashboardTile(icon: Icons.insights_rounded, title: 'کارکردگی رپورٹ',
                        subtitle: 'مشق، نتائج اور پیش رفت', accent: const Color(0xFF8BC9D1),
                        onTap: () => _comingSoon(context, 'کارکردگی رپورٹ')),
                      _DashboardTile(icon: Icons.school_rounded, title: 'استاد کا حصہ',
                        subtitle: 'طلبہ کی نگرانی اور رہنمائی', accent: const Color(0xFFD8B0E8),
                        onTap: () => _comingSoon(context, 'استاد کا حصہ')),
                    ],
                  ),
                  const SizedBox(height: 11),
                  _DashboardTile(
                    icon: Icons.settings_rounded,
                    title: 'ترتیبات',
                    subtitle: 'زبان، رسم الخط، آواز، آف لائن سہولت اور رازداری',
                    accent: _gold,
                    wide: true,
                    onTap: () => _comingSoon(context, 'ترتیبات'),
                  ),
                  const SizedBox(height: 13),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _gold.withValues(alpha: .9), width: 1.2),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0D514D), Color(0xFF082B30)],
                      ),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: .25),
                          blurRadius: 12, offset: const Offset(0, 5)),
                      ],
                    ),
                    child: Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              const Icon(Icons.volunteer_activism_rounded,
                                color: Color(0xFFFFD978), size: 25),
                              const SizedBox(height: 4),
                              const Text('مفت خدمت، صدقۂ جاریہ',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Color(0xFFFFE6A0),
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 48,
                          color: _gold.withValues(alpha: .75)),
                        Expanded(
                          child: Column(
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [Color(0xFF16D5F0), Color(0xFF8B62F4)],
                                ).createShader(bounds),
                                child: const Text('ZA',
                                  style: TextStyle(color: Colors.white, fontSize: 32,
                                    height: 1, fontWeight: FontWeight.w900,
                                    letterSpacing: -2)),
                              ),
                              const SizedBox(height: 2),
                              const Text('ZARAR DIGITAL ART',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.white,
                                  fontSize: 10, letterSpacing: 1.3,
                                  fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('یہ ایپ مکمل طور پر مفت اور بلا اشتہار ہے۔',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 11)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DashboardTile extends StatelessWidget {
  const _DashboardTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
    this.wide = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: wide ? 15 : 11, vertical: wide ? 12 : 10),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF10514D), Color(0xFF082D31), Color(0xFF062528)],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: accent.withValues(alpha: .72), width: 1.25),
            boxShadow: [
              BoxShadow(color: accent.withValues(alpha: .10),
                blurRadius: 13, offset: const Offset(0, 4)),
              BoxShadow(color: Colors.black.withValues(alpha: .25),
                blurRadius: 8, offset: const Offset(0, 4)),
            ],
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: wide ? 50 : 54,
                height: wide ? 50 : 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: .10),
                  border: Border.all(color: accent, width: 1.3),
                  boxShadow: [BoxShadow(color: accent.withValues(alpha: .12), blurRadius: 10)],
                ),
                child: Icon(icon, color: accent, size: wide ? 27 : 30),
              ),
              SizedBox(width: wide ? 13 : 9),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, textAlign: TextAlign.right,
                      style: const TextStyle(color: Color(0xFFFFE9B2),
                        fontSize: 16, fontWeight: FontWeight.bold,
                        shadows: [Shadow(color: Colors.black54, blurRadius: 5)])),
                    const SizedBox(height: 4),
                    Text(subtitle, textAlign: TextAlign.right,
                      maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70,
                        fontSize: 10.5, height: 1.4)),
                  ],
                ),
              ),
              if (wide) const SizedBox(width: 7),
              if (wide) Icon(Icons.chevron_left_rounded, color: accent, size: 25),
            ],
          ),
        ),
      ),
    );
  }
}

class ListeningHomePage extends StatefulWidget {
  const ListeningHomePage({super.key});

  @override
  State<ListeningHomePage> createState() => _ListeningHomePageState();
}

class _ListeningHomePageState extends State<ListeningHomePage> {
  TajweedClient? _client;
  TajweedModel? _model;
  TajweedSession? _activeSession;

  bool _loading = false;
  bool _downloading = false;
  bool _listening = false;
  bool _finishRequested = false;
  TajweedHeads? _completedHeads;
  bool _referenceReady = false;
  String _referenceStatus = 'قرآنی حوالہ ابھی چیک نہیں ہوا۔';
  String _calibrationStatus = 'ماڈل کی calibration ابھی چیک نہیں ہوئی۔';
  int _juzAyahsLoaded = 0;
  int _juzWordsLoaded = 0;
  int _juzMaddEntries = 0;
  String _heard = '';
  TajweedDecoded? _liveDecoded;
  String _status = 'پہلی مرتبہ ماڈل ڈاؤن لوڈ کرنے کے لیے انٹرنیٹ درکار ہوگا۔';
  String _downloadProgress = '';
  String? _error;
  String? _diagnostic;

  Future<TajweedClient> _getClient() async {
    if (_client != null) return _client!;
    const key = String.fromEnvironment('QURANLAB_KEY');
    if (key.isEmpty) {
      throw StateError(
        'Quran Lab key is missing. Run with --dart-define-from-file=quranlab.json.',
      );
    }
    _client = await TajweedClient.create(key);
    return _client!;
  }

  void _validateReferenceAyah(
    int surah,
    int ayah,
    List<TajweedReferenceWord> words,
  ) {
    if (words.isEmpty) {
      throw StateError('Reference is empty for $surah:$ayah.');
    }
    for (var i = 0; i < words.length; i++) {
      final word = words[i];
      if (word.index != i ||
          word.units.isEmpty ||
          word.flags.length != word.units.length ||
          word.forms.isEmpty ||
          word.madd.any((entry) =>
              entry.unit < 0 || entry.unit >= word.units.length)) {
        throw StateError('Reference record failed validation at $surah:$ayah word ${i + 1}.');
      }
    }
  }

  Future<TajweedModel> _getModel() async {
    if (_model != null) return _model!;
    final client = await _getClient();
    setState(() {
      _downloading = true;
      _downloadProgress = 'ماڈل تیار ہو رہا ہے…';
    });
    final model = await client.model(
      onProgress: (done, total) {
        if (!mounted) return;
        setState(() {
          _downloadProgress = total > 0
              ? 'ماڈل ڈاؤن لوڈ: ${(done * 100 / total).toStringAsFixed(0)}٪'
              : 'ماڈل تیار ہو رہا ہے…';
        });
      },
    );
    // Quran Lab's reference pack is optional in the SDK build currently served.
    // Fetch it only when the model exposes it; never fabricate a Quran reference.
    final calibration = model.calibration;
    final calibrationStatus = calibration == null
        ? 'اس ماڈل میں calibration دستیاب نہیں؛ خودکار اصلاح بند ہے۔'
        : 'Calibration: ${calibration.format} | Model: ${calibration.modelId ?? "نامعلوم"} | Contexts: ${calibration.contexts.join(", ")} | Presets: ${calibration.presets.join(", ")}';

    final reference = model.reference;
    var referenceReady = false;
    var referenceStatus = 'اس ماڈل ورژن میں قرآنی حوالہ دستیاب نہیں؛ خودکار اصلاح بند رہے گی۔';
    var juzAyahs = 0;
    var juzWords = 0;
    var juzMadd = 0;
    if (reference != null) {
      try {
        await reference.fetch();
        // Juz 1: Al-Fatihah 1:1-7 and Al-Baqarah 2:1-141.
        // Load every phonetic reference record; this verifies pack coverage,
        // but does not score learner audio or declare recitation errors.
        for (var ayah = 1; ayah <= 7; ayah++) {
          final words = await reference.words(1, ayah);
          _validateReferenceAyah(1, ayah, words);
          await reference.crossAyah(1, ayah);
          juzAyahs++;
          juzWords += words.length;
          juzMadd += words.fold<int>(0, (sum, word) => sum + word.madd.length);
        }
        for (var ayah = 1; ayah <= 141; ayah++) {
          final words = await reference.words(2, ayah);
          _validateReferenceAyah(2, ayah, words);
          await reference.crossAyah(2, ayah);
          juzAyahs++;
          juzWords += words.length;
          juzMadd += words.fold<int>(0, (sum, word) => sum + word.madd.length);
        }
        referenceReady = juzAyahs == 148;
        referenceStatus = referenceReady
            ? 'پہلے پارے کا صوتی حوالہ مکمل لوڈ ہوا: 148 آیات، $juzWords الفاظ، $juzMadd مدّ اندراجات۔ یہ حوالہ جاتی ڈیٹا ہے، خودکار غلطی کا فیصلہ نہیں۔'
            : 'پہلے پارے کا حوالہ نامکمل ہے؛ خودکار اصلاح بند ہے۔';
      } catch (e) {
        referenceStatus = 'قرآنی حوالہ حاصل یا پڑھا نہیں جا سکا: $e';
      }
    }
    if (!mounted) return model;
    setState(() {
      _referenceReady = referenceReady;
      _referenceStatus = referenceStatus;
      _calibrationStatus = calibrationStatus;
      _juzAyahsLoaded = juzAyahs;
      _juzWordsLoaded = juzWords;
      _juzMaddEntries = juzMadd;
      _model = model;
      _downloading = false;
      _downloadProgress = 'ماڈل تیار ہے۔ بعد میں آف لائن بھی کام کر سکتا ہے۔';
    });
    return model;
  }

  Future<void> _loadModel() async {
    if (_loading || _downloading || _listening) return;
    setState(() {
      _loading = true;
      _error = null;
      _status = 'Quran Lab ماڈل لوڈ کیا جا رہا ہے…';
    });
    try {
      await _getModel();
      if (!mounted) return;
      setState(() => _status = 'ماڈل تیار ہے۔ اب نمونہ یا اپنی تلاوت آزمائیں۔');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _status = 'ماڈل لوڈ نہیں ہو سکا۔ انٹرنیٹ اور Key چیک کریں۔';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _runTake({required bool useSample}) async {
    if (_loading || _downloading || _listening) return;
    setState(() {
      _loading = true;
      _error = null;
      _heard = '';
      _liveDecoded = null;
      _status = 'ماڈل تیار کیا جا رہا ہے…';
    });

    try {
      final model = await _getModel();
      if (useSample && model.sampleClips.isEmpty) {
        throw StateError('اس ماڈل میں آزمائشی تلاوت کا نمونہ موجود نہیں۔ اپنی تلاوت کے لیے مائیکروفون استعمال کریں۔');
      }
      // The calibrated feedback engine needs whole-take heads. These are
      // collected for the completed ayah only; chunk heads are not scored.
      const options = TajweedSessionOptions(
        endOnSilenceMs: 1500,
        heads: [
          'log_probs',
          'inter1_log_probs',
          'timing_log_probs',
          'attr_qalqalah',
          'gem',
        ],
      );
      final session = useSample
          ? await model.listenFrom(model.sampleClips.first, options: options)
          : await model.listen(options: options);

      if (!mounted) {
        await session.cancel();
        return;
      }
      _activeSession = session;
      _finishRequested = false;
      _completedHeads = null;
      setState(() {
        _loading = false;
        _listening = true;
        _status = useSample
            ? 'ماڈل کے فراہم کردہ نمونے کی شناخت جاری ہے…'
            : 'اب قرآن پاک کی تلاوت شروع کریں۔';
      });

      await for (final chunk in session.chunks) {
        if (!mounted) return;
        setState(() {
          _heard = chunk.decoded.text;
          _liveDecoded = chunk.decoded;
        });
      }

      // Finish returns whole-take heads for a future calibrated assessment.
      // Never score the per-chunk heads or decoded text as a correction.
      final takeHeads = _finishRequested
          ? _completedHeads!
          : await session.finish();
      final finalDecoded = takeHeads.decoded();
      if (!mounted) return;
      setState(() {
        _listening = false;
        _heard = finalDecoded.text;
        _liveDecoded = finalDecoded;
        _status = _referenceReady
            ? 'آیت کا مکمل ٹیک موصول ہوا۔ حوالہ موجود ہے، مگر مستند اسکورنگ انجن ابھی شامل نہیں؛ غلطی کا خودکار فیصلہ بند ہے۔'
            : 'آیت کا مکمل ٹیک موصول ہوا۔ قرآنی حوالہ دستیاب نہیں؛ صرف سنی گئی آواز دکھائی جا رہی ہے۔';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _listening = false;
        _error = e.toString();
        _status = 'سیٹ اَپ یا مائیکروفون میں مسئلہ پیش آیا۔';
      });
    } finally {
      _activeSession = null;
      if (mounted) {
        setState(() {
          _loading = false;
          _listening = false;
        });
      }
    }
  }

  Future<void> _stopTake() async {
    final session = _activeSession;
    if (session == null) return;
    setState(() => _status = 'تلاوت ختم کی جا رہی ہے…');
    try {
      _finishRequested = true;
      _completedHeads = await session.finish();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  Future<void> _showDiagnosis() async {
    try {
      final client = await _getClient();
      final report = await client.diagnose();
      if (!mounted) return;
      setState(() => _diagnostic = report.json);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  @override
  void dispose() {
    _activeSession?.cancel();
    _model = null;
    _client = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سمیع القرآن'),
        centerTitle: true,
        backgroundColor: _background,
        actions: [
          IconButton(
            tooltip: 'تشخیصی رپورٹ',
            onPressed: _loading || _listening ? null : _showDiagnosis,
            icon: const Icon(Icons.health_and_safety_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 16),
            const Icon(Icons.menu_book_rounded, size: 72, color: _gold),
            const SizedBox(height: 14),
            const Text(
              'حفظ کی مشق، توجہ اور رہنمائی کے ساتھ',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            const Text(
              'ابتدائی آزمائشی نسخہ — پہلا پارہ',
              textAlign: TextAlign.center,
              style: TextStyle(color: _teal),
            ),
            const SizedBox(height: 24),
            Card(
              color: _surface,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(_status, textAlign: TextAlign.center),
                    if (_downloadProgress.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Text(_downloadProgress,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: _teal)),
                    ],
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: (_loading || _downloading || _listening)
                          ? null
                          : _loadModel,
                      icon: _loading || _downloading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.download_rounded),
                      label: Text(_downloading || _loading
                          ? 'تیاری جاری ہے…'
                          : 'ماڈل ڈاؤن لوڈ / تیار کریں'),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: (_loading || _downloading || _listening)
                          ? null
                          : () => _runTake(useSample: true),
                      icon: const Icon(Icons.play_circle_outline),
                      label: const Text('نمونہ تلاوت آزمائیں'),
                    ),
                    const SizedBox(height: 10),
                    FilledButton.icon(
                      onPressed: (_loading || _downloading || _listening)
                          ? null
                          : () => _runTake(useSample: false),
                      icon: const Icon(Icons.mic),
                      label: const Text('اپنی تلاوت شروع کریں'),
                    ),
                    if (_listening) ...[
                      const SizedBox(height: 14),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.mic, color: _teal),
                          SizedBox(width: 8),
                          Text('آپ کی تلاوت سنی جا رہی ہے'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _LiveSoundWave(active: _listening),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _stopTake,
                        icon: const Icon(Icons.stop_circle_outlined),
                        label: const Text('تلاوت روکیں'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text('ماڈل کی Calibration', style: TextStyle(fontSize: 17)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _gold.withValues(alpha: 0.35)),
              ),
              child: Text(_calibrationStatus, textAlign: TextAlign.right),
            ),
            const SizedBox(height: 18),
            const Text('پہلے پارے کا صوتی حوالہ', style: TextStyle(fontSize: 17)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _gold.withValues(alpha: 0.35)),
              ),
              child: Text(
                '$_referenceStatus\\nلوڈ شدہ آیات: $_juzAyahsLoaded / 148'
                '\\nالفاظ: $_juzWordsLoaded | مدّ اندراجات: $_juzMaddEntries',
                textAlign: TextAlign.right,
              ),
            ),
            const SizedBox(height: 18),
            const Text('تلاوت کی لائیو ٹریکنگ', style: TextStyle(fontSize: 17)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _teal.withValues(alpha: 0.42)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _LiveSoundWave(active: _listening),
                  const SizedBox(height: 12),
                  const Text(
                    'تلاوت کے دوران شناختی اشارے',
                    textAlign: TextAlign.right,
                    style: TextStyle(color: _teal, fontSize: 14,
                      fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'یہ ٹوکن ماڈل کی تجرباتی صوتی شناخت ہیں؛ انہیں قرآن کے درست الفاظ یا غلطی کا حتمی فیصلہ نہ سمجھیں۔',
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.white60, fontSize: 11,
                      height: 1.5),
                  ),
                  const SizedBox(height: 8),
                  if (_liveDecoded == null || _liveDecoded!.tokens.isEmpty)
                    const Text(
                      'تلاوت شروع ہونے پر آواز کی شناخت یہاں ظاہر ہوگی۔',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.white60, height: 1.7),
                    )
                  else
                    Wrap(
                      alignment: WrapAlignment.end,
                      textDirection: TextDirection.rtl,
                      spacing: 7,
                      runSpacing: 9,
                      children: [
                        for (var i = 0; i < _liveDecoded!.tokens.length; i++)
                          _SoundTokenChip(
                            label: _liveDecoded!.tokens[i].name,
                            settled: i < _liveDecoded!.settled,
                          ),
                      ],
                    ),
                  const SizedBox(height: 10),
                  Text(
                    'مستحکم شناختی ٹوکن: ${_liveDecoded?.settled ?? 0} / ${_liveDecoded?.tokens.length ?? 0}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'نوٹ: متحرک ساؤنڈ ویو مائیکروفون کے فعال ہونے کا بصری اشارہ ہے، یہ حقیقی آواز کی شدت (volume) کا گراف نہیں۔',
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.white54, fontSize: 10.5,
                      height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text('ماڈل نے کیا سنا؟', style: TextStyle(fontSize: 17)),
            const SizedBox(height: 8),
            Container(
              constraints: const BoxConstraints(minHeight: 90),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _teal.withValues(alpha: 0.35)),
              ),
              child: SelectableText(
                _heard.isEmpty ? 'شناخت شدہ آواز یہاں ظاہر ہوگی۔' : _heard,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 20, height: 1.8),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              SelectableText(_error!,
                  style: const TextStyle(color: Colors.redAccent)),
            ],
            if (_diagnostic != null) ...[
              const SizedBox(height: 16),
              const Text('تشخیصی رپورٹ', style: TextStyle(fontSize: 17)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(_diagnostic!,
                    style: const TextStyle(fontSize: 12)),
              ),
            ],
            const SizedBox(height: 24),
            const Text(
              'اہم وضاحت: خودکار شناخت یا اصلاح میں غلطی ہو سکتی ہے۔ یہ کسی مستند قاری یا قرآن استاد کا متبادل نہیں۔',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, height: 1.6),
            ),
            const SizedBox(height: 12),
            const Text(
              'یہ ایپ مکمل طور پر مفت اور بلا اشتہار صدقۂ جاریہ کے ارادے سے بنائی جا رہی ہے۔',
              textAlign: TextAlign.center,
              style: TextStyle(color: _gold, height: 1.6),
            ),
            const SizedBox(height: 12),
            const Text(
              'Quran Lab کی اپنی ریکارڈنگ شیئرنگ اجازت کی اسکرین آ سکتی ہے۔ ریکارڈنگ شیئر کرنے کا فیصلہ ہر سیکھنے والے کا اپنا ہوگا۔',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54, height: 1.5, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}


class _SoundTokenChip extends StatelessWidget {
  const _SoundTokenChip({
    required this.label,
    required this.settled,
  });

  final String label;
  final bool settled;

  @override
  Widget build(BuildContext context) {
    final color = settled ? _teal : _gold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: settled ? .16 : .07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: .75)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: settled ? const Color(0xFFE5FFF8) : Colors.white60,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LiveSoundWave extends StatefulWidget {
  const _LiveSoundWave({required this.active});

  final bool active;

  @override
  State<_LiveSoundWave> createState() => _LiveSoundWaveState();
}

class _LiveSoundWaveState extends State<_LiveSoundWave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    if (widget.active) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant _LiveSoundWave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.active && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF082B2D),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _teal.withValues(alpha: .28)),
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => CustomPaint(
          painter: _WavePainter(
            phase: _controller.value * 2 * math.pi,
            active: widget.active,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter({required this.phase, required this.active});

  final double phase;
  final bool active;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = _teal.withValues(alpha: active ? .95 : .48);
    const bars = 40;
    final centerY = size.height / 2;
    final gap = size.width / (bars + 1);
    for (var i = 0; i < bars; i++) {
      final envelope = math.sin((i + 1) * math.pi / (bars + 1)).abs();
      final motion = active
          ? (.18 + .82 * (math.sin(phase + i * .58).abs()))
          : .18;
      final height = 5 + (size.height * .40 * envelope * motion);
      final x = gap * (i + 1);
      canvas.drawLine(
        Offset(x, centerY - height / 2),
        Offset(x, centerY + height / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.active != active;
}
