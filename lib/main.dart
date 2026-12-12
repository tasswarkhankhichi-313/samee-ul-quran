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
                    child: const Icon(
                      Icons.menu_book_rounded,
                      color: _gold,
                      size: 66,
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
            colors: [Color(0xFF0B3435), _background, Color(0xFF061719)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 30),
            children: [
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _gold.withValues(alpha: 0.12),
                      border: Border.all(color: _gold.withValues(alpha: 0.7)),
                    ),
                    child: const Icon(Icons.menu_book_rounded, color: _gold, size: 28),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'سَمِیعُ الْقُرآن',
                          style: TextStyle(
                            color: Color(0xFFFFE8A8),
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'SAMEE-UL-QURAN',
                          style: TextStyle(
                            color: _teal,
                            fontSize: 10,
                            letterSpacing: 2.1,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'ترتیبات',
                    onPressed: () => _comingSoon(context, 'ترتیبات'),
                    icon: const Icon(Icons.settings_outlined, color: _gold),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: _gold.withValues(alpha: 0.48)),
                  gradient: const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF18595A), Color(0xFF0B292D)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.24),
                      blurRadius: 20,
                      offset: const Offset(0, 9),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    Icon(Icons.auto_awesome_rounded, color: _gold, size: 24),
                    SizedBox(height: 9),
                    Text(
                      'السلام علیکم ورحمۃ اللہ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFFFE8A8),
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'آئیے قرآنِ کریم کے حفظ اور دہرائی کا سفر شروع کریں',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.8),
                    ),
                    SizedBox(height: 15),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: Color(0x3322C7B5),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                        border: Border.fromBorderSide(
                          BorderSide(color: Color(0x6675D6C5)),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        child: Text(
                          'پہلا پارہ  •  ابتدائی آزمائشی مرحلہ',
                          style: TextStyle(color: Color(0xFFB7F0E5), fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
                decoration: BoxDecoration(
                  color: _surface.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _teal.withValues(alpha: 0.22)),
                ),
                child: const Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Icon(Icons.lock_outline_rounded, color: _teal, size: 21),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'فی الحال پہلے پارے کی آزمائش دستیاب ہے۔ باقی پارے اگلے مراحل میں شامل ہوں گے۔',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.7),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Row(
                textDirection: TextDirection.rtl,
                children: [
                  Expanded(
                    child: Text(
                      'آپ کی قرآنی منزل',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFFFFE8A8),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '۷ حصے',
                    style: TextStyle(color: _teal, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 13),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.08,
                children: [
                  _DashboardTile(
                    icon: Icons.graphic_eq_rounded,
                    title: 'حفظ سنائیں',
                    subtitle: 'اپنی تلاوت سنوائیں',
                    accent: _teal,
                    onTap: () => _openListening(context),
                  ),
                  _DashboardTile(
                    icon: Icons.menu_book_rounded,
                    title: 'قرآن پڑھیں',
                    subtitle: 'پارہ، سورت اور آیات',
                    accent: _gold,
                    onTap: () => _comingSoon(context, 'قرآن پڑھیں'),
                  ),
                  _DashboardTile(
                    icon: Icons.repeat_rounded,
                    title: 'سبق دہرائیں',
                    subtitle: 'سبق، سبقی اور منزل',
                    accent: const Color(0xFF9ED6B2),
                    onTap: () => _comingSoon(context, 'سبق دہرائیں'),
                  ),
                  _DashboardTile(
                    icon: Icons.auto_stories_rounded,
                    title: 'ترجمہ و تفسیر',
                    subtitle: 'مستند سنی مصادر',
                    accent: const Color(0xFFE7C78A),
                    onTap: () => _comingSoon(context, 'ترجمہ و تفسیر'),
                  ),
                  _DashboardTile(
                    icon: Icons.insights_rounded,
                    title: 'کارکردگی رپورٹ',
                    subtitle: 'مشق اور پیش رفت',
                    accent: const Color(0xFF8BC9D1),
                    onTap: () => _comingSoon(context, 'کارکردگی رپورٹ'),
                  ),
                  _DashboardTile(
                    icon: Icons.school_outlined,
                    title: 'استاد کا حصہ',
                    subtitle: 'طلبہ کی نگرانی',
                    accent: const Color(0xFFD8B0E8),
                    onTap: () => _comingSoon(context, 'استاد کا حصہ'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _DashboardTile(
                icon: Icons.tune_rounded,
                title: 'ترتیبات',
                subtitle: 'زبان، رسم الخط، آواز، آف لائن سہولت اور رازداری',
                accent: _gold,
                wide: true,
                onTap: () => _comingSoon(context, 'ترتیبات'),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D292B),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _gold.withValues(alpha: 0.25)),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.volunteer_activism_outlined, color: _gold, size: 23),
                    SizedBox(height: 8),
                    Text(
                      'مفت خدمت، صدقۂ جاریہ',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFFFE8A8), fontSize: 14,
                        fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'یہ ایپ مکمل طور پر مفت اور بلا اشتہار ہے۔',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60, height: 1.7, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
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
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: wide ? 15 : 13),
          decoration: BoxDecoration(
            color: const Color(0xFF10383A).withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: accent.withValues(alpha: 0.42)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.13),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: 0.12),
                  border: Border.all(color: accent.withValues(alpha: 0.55)),
                ),
                child: Icon(icon, color: accent, size: 25),
              ),
              SizedBox(width: wide ? 14 : 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, textAlign: TextAlign.right,
                      style: const TextStyle(color: Color(0xFFFFEBC0),
                        fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(subtitle, textAlign: TextAlign.right,
                      style: const TextStyle(color: Colors.white60,
                        fontSize: 11, height: 1.45)),
                  ],
                ),
              ),
              if (wide) const SizedBox(width: 8),
              if (wide) Icon(Icons.chevron_left_rounded, color: accent),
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
        setState(() => _heard = chunk.decoded.text);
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
                      const SizedBox(height: 10),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.graphic_eq, color: _teal),
                          SizedBox(width: 8),
                          Text('مائیکروفون فعال ہے'),
                        ],
                      ),
                      const SizedBox(height: 10),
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
            const Text('ماڈل نے کیا سنا؟', style: TextStyle(fontSize: 17)),
            const SizedBox(height: 8),
            Container(
              constraints: const BoxConstraints(minHeight: 110),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _teal.withValues(alpha: 0.35)),
              ),
              child: SelectableText(
                _heard.isEmpty ? 'نمونہ یا اپنی تلاوت کے بعد شناخت شدہ آواز یہاں ظاہر ہوگی۔' : _heard,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 22, height: 1.8),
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
