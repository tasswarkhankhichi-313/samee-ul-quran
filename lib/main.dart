import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    Future<void>.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF032C2B),
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash_reference.jpg',
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (_, error, stack) => const Center(
            child: Text('سمیع القرآن', style: TextStyle(
              color: Color(0xFFFFE8A2), fontSize: 32,
              fontWeight: FontWeight.bold)),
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
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FeaturePlaceholderPage(feature: feature),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF032C2B),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final imageHeight = constraints.maxHeight;
            return SingleChildScrollView(
              child: SizedBox(
                width: width,
                height: imageHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/dashboard_reference.jpg',
                      fit: BoxFit.fill,
                      errorBuilder: (_, error, stack) => const Center(
                        child: Text('سمیع القرآن',
                          style: TextStyle(color: Color(0xFFFFE8A2))),
                      ),
                    ),
                    // Invisible tap areas preserve the exact supplied artwork
                    // while keeping the main dashboard actions usable.
                    _tap(context, width, imageHeight, .025, .310, .465, .100,
                      () => _openListening(context)),
                    _tap(context, width, imageHeight, .510, .310, .465, .100,
                      () => _comingSoon(context, 'قرآن پڑھیں')),
                    _tap(context, width, imageHeight, .025, .420, .465, .100,
                      () => _comingSoon(context, 'سبق دہرائیں')),
                    _tap(context, width, imageHeight, .510, .420, .465, .100,
                      () => _comingSoon(context, 'ترجمہ و تفسیر')),
                    _tap(context, width, imageHeight, .025, .525, .465, .100,
                      () => _comingSoon(context, 'کارکردگی رپورٹ')),
                    _tap(context, width, imageHeight, .510, .525, .465, .100,
                      () => _comingSoon(context, 'استاد کا حصہ')),
                    _tap(context, width, imageHeight, .025, .635, .950, .075,
                      () => _comingSoon(context, 'ترتیبات')),
                    _tap(context, width, imageHeight, .000, .925, .200, .075,
                      () => _comingSoon(context, 'رپورٹ')),
                    _tap(context, width, imageHeight, .200, .925, .200, .075,
                      () => _comingSoon(context, 'استاد')),
                    _tap(context, width, imageHeight, .400, .925, .200, .075,
                      () {}),
                    _tap(context, width, imageHeight, .600, .925, .200, .075,
                      () => _comingSoon(context, 'قرآن')),
                    _tap(context, width, imageHeight, .800, .925, .200, .075,
                      () => _comingSoon(context, 'ترتیبات')),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _tap(
    BuildContext context,
    double width,
    double height,
    double left,
    double top,
    double tapWidth,
    double tapHeight,
    VoidCallback onTap,
  ) {
    return Positioned(
      left: width * left,
      top: height * top,
      width: width * tapWidth,
      height: height * tapHeight,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: const Color(0x33FFE08A),
          highlightColor: const Color(0x22FFE08A),
        ),
      ),
    );
  }
}

class FeaturePlaceholderPage extends StatelessWidget {
  const FeaturePlaceholderPage({super.key, required this.feature});

  final String feature;

  String get _description {
    switch (feature) {
      case 'قرآن پڑھیں':
      case 'قرآن':
        return 'قرآنِ کریم کی سورتوں اور آیات کا مطالعہ۔ پہلے پارے کا مطالعہ اگلے مرحلے میں فعال ہوگا۔';
      case 'سبق دہرائیں':
        return 'سبق، سبقی اور منزل کی دہرائی کے لیے یہ حصہ تیار کیا جا رہا ہے۔';
      case 'ترجمہ و تفسیر':
        return 'مستند اہلِ سنت مصادر کے ساتھ ترجمہ و تفسیر کا حصہ تیار کیا جا رہا ہے۔';
      case 'کارکردگی رپورٹ':
      case 'رپورٹ':
        return 'آپ کی مشق اور پیش رفت کی رپورٹ یہاں دکھائی جائے گی۔';
      case 'استاد کا حصہ':
      case 'استاد':
        return 'استاد کے لیے طلبہ کی نگرانی اور رہنمائی کا حصہ تیار کیا جا رہا ہے۔';
      default:
        return 'زبان، رسم الخط، آواز اور رازداری کی ترتیبات یہاں دستیاب ہوں گی۔';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF032C2B),
      appBar: AppBar(
        title: Text(feature),
        centerTitle: true,
        backgroundColor: const Color(0xFF032C2B),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.auto_stories_rounded, size: 72,
                    color: _gold),
                const SizedBox(height: 20),
                Text(feature, textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: _gold, fontSize: 25,
                      fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Text(_description, textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70, fontSize: 16, height: 1.8)),
                const SizedBox(height: 24),
                const Text('یہ حصہ اگلی اپ ڈیٹ میں مکمل ہوگا۔',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: _teal, fontSize: 14)),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('واپس ہوم پر جائیں'),
                ),
              ],
            ),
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
  List<String> _juzOneAyahs = const [];
  bool _quranTextLoading = true;
  String? _quranTextError;
  String _heard = '';
  TajweedDecoded? _liveDecoded;
  String _status = 'پہلی مرتبہ ماڈل ڈاؤن لوڈ کرنے کے لیے انٹرنیٹ درکار ہوگا۔';
  String _downloadProgress = '';
  String? _error;
  int _selectedSurah = 1;
  int _selectedAyah = 1;
  final Set<String> _practiceCompletedAyahs = <String>{};
  String get _selectedPracticeKey => '$_selectedSurah:$_selectedAyah';
  @override
  void initState() {
    super.initState();
    _loadJuzOneText();
  }

  Future<void> _loadJuzOneText() async {
    try {
      final raw = await rootBundle.loadString('assets/quran/juz1_uthmani.txt');
      final ayahs = raw.split('\n').map((line) => line.trim())
          .where((line) => line.isNotEmpty && !line.startsWith('#')).toList(growable: false);
      if (ayahs.length != 148) {
        throw FormatException('Expected 148 Juz 1 ayahs, found ${ayahs.length}.');
      }
      if (!mounted) return;
      setState(() { _juzOneAyahs = ayahs; _quranTextLoading = false; _quranTextError = null; });
    } catch (error) {
      if (!mounted) return;
      setState(() { _quranTextLoading = false; _quranTextError = error.toString(); });
    }
  }

  String? get _selectedAyahText {
    if (_juzOneAyahs.length != 148) return null;
    final index = _selectedSurah == 1 ? _selectedAyah - 1 : 7 + _selectedAyah - 1;
    if (index < 0 || index >= _juzOneAyahs.length) return null;
    return _juzOneAyahs[index];
  }

  int get _selectedSurahAyahCount => _selectedSurah == 1 ? 7 : 141;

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
    final reference = model.reference;
    var referenceReady = false;
    var juzAyahs = 0;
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
        }
        for (var ayah = 1; ayah <= 141; ayah++) {
          final words = await reference.words(2, ayah);
          _validateReferenceAyah(2, ayah, words);
          await reference.crossAyah(2, ayah);
          juzAyahs++;
        }
        referenceReady = juzAyahs == 148;
      } catch (_) {
        referenceReady = false;
      }
    }
    if (!mounted) return model;
    setState(() {
      _referenceReady = referenceReady;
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
      // Tell Quran Lab which single ayah this take is intended to cover.
      // This is usage attribution only; it does not score or validate recitation.
      await session.reportRecited(
        surah: _selectedSurah,
        ayahFrom: _selectedAyah,
        ayahTo: _selectedAyah,
      );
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

  Widget _buildLiveTokenTrace() {
    final decoded = _liveDecoded;
    final tokens = decoded?.tokens ?? const [];
    final settled = decoded?.settled ?? 0;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF082B2D),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _teal.withValues(alpha: .35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('آواز کی لائیو ٹریکنگ',
            textAlign: TextAlign.right,
            style: TextStyle(color: _teal, fontSize: 15,
              fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          Text(
            tokens.isEmpty
              ? (_listening ? 'آواز کے یونٹس کا انتظار ہے…' :
                 'تلاوت شروع ہونے پر سنے گئے صوتی یونٹس یہاں آئیں گے۔')
              : 'مستحکم یونٹس: $settled / ${tokens.length}',
            textAlign: TextAlign.right,
            style: const TextStyle(color: Colors.white60, fontSize: 11)),
          if (tokens.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 5,
              runSpacing: 6,
              children: List.generate(tokens.length, (index) {
                final token = tokens[index];
                return Tooltip(
                  message: '${token.firstMs} ms  •  ${((token.confidence ?? 0) * 100).toStringAsFixed(1)}٪',
                  child: _SoundTokenChip(
                    label: token.name,
                    settled: index < settled,
                  ),
                );
              }),
            ),
          ],
          const SizedBox(height: 7),
          const Text(
            'یہ ماڈل کے شناخت کردہ صوتی یونٹس ہیں، قرآنی الفاظ کی تصدیق یا غلطی کا فیصلہ نہیں۔',
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.white54, fontSize: 10, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildModelDiagnostics() {
    final model = _model;
    if (model == null) return const SizedBox.shrink();

    final calibration = model.calibration;
    final context = model.defaultContext;
    final rows = <Widget>[
      _diagnosticRow('ماڈل شناخت', '${model.id} • ${model.version}'),
      _diagnosticRow('Build', model.build.substring(0, 12)),
      _diagnosticRow('Default context', context),
      _diagnosticRow('دستیاب contexts', model.contexts.join('، ')),
      _diagnosticRow('قرآنی حوالہ', _referenceReady ? '148 آیات کا ریکارڈ دستیاب' : 'مکمل دستیاب نہیں'),
      _diagnosticRow('Calibration', calibration == null ? 'دستیاب نہیں' : calibration.format),
    ];

    if (calibration != null) {
      rows.add(_diagnosticRow(
        'Calibration SHA-256',
        calibration.sha256.length >= 12
            ? calibration.sha256.substring(0, 12)
            : calibration.sha256,
      ));
      for (final siteClass in calibration.classes) {
        rows.add(_diagnosticRow(
          siteClass,
          calibration.status(context, siteClass) ?? 'status نامعلوم',
        ));
      }
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF082B2D),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _gold.withValues(alpha: .35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ماڈل کی تکنیکی حالت',
            textAlign: TextAlign.right,
            style: TextStyle(color: _gold, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...rows,
          const SizedBox(height: 8),
          const Text(
            'یہ صرف ماڈل اور calibration کی تشخیصی معلومات ہیں۔ جب تک سرکاری engine vectors کے ساتھ اسکورنگ کی تصدیق نہیں ہوتی، ایپ کسی تلاوت کو غلط قرار نہیں دے گی۔',
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.white60, fontSize: 11, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _diagnosticRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.left,
              style: const TextStyle(color: _teal, fontSize: 11),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            textAlign: TextAlign.right,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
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
    final busy = _loading || _downloading;
    return Scaffold(
      appBar: AppBar(
        title: const Text('سمیع القرآن'),
        centerTitle: true,
        backgroundColor: _background,
        actions: [
          IconButton(
            tooltip: 'تشخیصی معلومات',
            onPressed: null,
            icon: const Icon(Icons.shield_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D4542), Color(0xFF062B2C)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _gold.withValues(alpha: .75)),
              ),
              child: Column(
                children: [
                  const Icon(Icons.menu_book_rounded, color: _gold, size: 34),
                  const SizedBox(height: 5),
                  const Text('حفظ سنائیں',
                    style: TextStyle(color: _gold, fontSize: 22,
                      fontWeight: FontWeight.bold)),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(child: _selectorDropdown<int>(
                      value: _selectedSurah,
                      items: const [
                        DropdownMenuItem(value: 1, child: Text('الفاتحہ')),
                        DropdownMenuItem(value: 2, child: Text('البقرہ')),
                      ],
                      onChanged: _listening || busy ? null : (value) {
                        if (value == null) return;
                        setState(() {
                          _selectedSurah = value;
                          _selectedAyah = 1;
                          _heard = '';
                          _liveDecoded = null;
                        });
                      },
                    )),
                    const SizedBox(width: 7),
                    Expanded(child: _selectorDropdown<int>(
                      value: _selectedAyah,
                      items: List.generate(_selectedSurahAyahCount, (i) =>
                        DropdownMenuItem(value: i + 1,
                          child: Text('آیت ${i + 1}'))),
                      onChanged: _listening || busy ? null : (value) {
                        if (value == null) return;
                        setState(() {
                          _selectedAyah = value;
                          _heard = '';
                          _liveDecoded = null;
                        });
                      },
                    )),
                  ]),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF082B2D),
                      borderRadius: BorderRadius.circular(17),
                      border: Border.all(color: _gold.withValues(alpha: .55)),
                    ),
                    child: Column(children: [
                      Text(_selectedSurah == 1 ? 'سورۃ الفاتحہ' : 'سورۃ البقرہ',
                        style: const TextStyle(color: _gold, fontSize: 14)),
                      const SizedBox(height: 12),
                      if (_quranTextLoading)
                        const Padding(padding: EdgeInsets.all(18), child: CircularProgressIndicator(color: _teal))
                      else if (_selectedAyahText != null)
                        SelectableText(
                          _selectedAyahText!,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(color: Colors.white, fontSize: 27, height: 2.0, fontWeight: FontWeight.w600),
                        )
                      else
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text('قرآنی متن لوڈ نہیں ہو سکا: ${_quranTextError ?? 'متن دستیاب نہیں'}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.orangeAccent, fontSize: 13)),
                        ),
                      const Text(
                        'قرآنی متن: Tanzil Project — Uthmani 1.1 | CC BY 3.0',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: _teal, fontSize: 10),
                      ),
                      const SizedBox(height: 12),
                      if (_selectedSurah == 1) Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 7,
                        runSpacing: 7,
                        children: List.generate(7, (index) => InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: _listening || busy ? null : () => setState(() {
                            _selectedAyah = index + 1;
                            _heard = '';
                            _liveDecoded = null;
                          }),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 36, height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: index + 1 == _selectedAyah
                                  ? _teal : Colors.transparent,
                              border: Border.all(color: index + 1 == _selectedAyah
                                  ? _gold : _teal.withValues(alpha: .55)),
                            ),
                            child: Text('${index + 1}',
                              style: TextStyle(
                                color: index + 1 == _selectedAyah
                                    ? _background : Colors.white,
                                fontWeight: FontWeight.bold)),
                          ),
                        )),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'آیت $_selectedAyah از $_selectedSurahAyahCount',
                        style: const TextStyle(color: _teal, fontSize: 12),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 14),
                  _LiveSoundWave(active: _listening),
                  const SizedBox(height: 9),
                  _buildLiveTokenTrace(),
                  const SizedBox(height: 8),
                  Text(
                    _listening ? '● آپ کی تلاوت سنی جا رہی ہے' :
                    (_heard.isNotEmpty ? 'تلاوت موصول ہو گئی' : 'مائیکروفون سے تلاوت شروع کریں'),
                    style: const TextStyle(color: _teal, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _miniAction('دوبارہ', Icons.replay,
                      () => _runTake(useSample: false))),
                    const SizedBox(width: 7),
                    Expanded(child: _miniAction('نمونہ', Icons.play_arrow,
                      () => _runTake(useSample: true))),
                    const SizedBox(width: 7),
                    Expanded(child: _miniAction(_listening ? 'روکیں' : 'سنائیں',
                      _listening ? Icons.stop : Icons.mic,
                      _listening ? _stopTake : () => _runTake(useSample: false))),
                  ]),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF082B2D),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _teal.withValues(alpha: .45)),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text('تلاوت کی شناخت',
                          textAlign: TextAlign.right,
                          style: TextStyle(color: _gold,
                            fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(
                          _heard.isEmpty
                            ? 'تلاوت مکمل ہونے پر شناختی نتیجہ یہاں محفوظ ہوگا۔'
                            : 'تلاوت موصول ہوئی۔ تفصیلی صوتی شناخت نیچے دیکھی جا سکتی ہے۔',
                          textAlign: TextAlign.right,
                          style: const TextStyle(color: Colors.white,
                            fontSize: 15, height: 1.8),
                        ),
                        if (_heard.isNotEmpty)
                          Theme(
                            data: Theme.of(context).copyWith(
                              dividerColor: Colors.transparent,
                            ),
                            child: ExpansionTile(
                              tilePadding: EdgeInsets.zero,
                              iconColor: _teal,
                              collapsedIconColor: _teal,
                              title: const Text('ماڈل کی خام صوتی شناخت دیکھیں',
                                textAlign: TextAlign.right,
                                style: TextStyle(color: _teal, fontSize: 13)),
                              children: [
                                SelectableText(_heard,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(color: Colors.white70,
                                    fontSize: 15, height: 1.8)),
                              ],
                            ),
                          ),
                        const SizedBox(height: 7),
                        const Text(
                          'یہ صوتی شناخت ہے، قرآنی لفظ کی تصدیق یا تجوید کا فیصلہ نہیں۔ لفظ بہ لفظ ٹریسنگ صرف مستند alignment اور جانچی ہوئی calibration کے بعد فعال ہوگی۔',
                          textAlign: TextAlign.right,
                          style: TextStyle(color: Colors.white60,
                            fontSize: 11, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Text('مشق کی پیش رفت', style: TextStyle(color: _teal)),
                    const Spacer(),
                    Text('${_practiceCompletedAyahs.length} / 148 آیات',
                      style: const TextStyle(color: _gold)),
                  ]),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: _teal,
                    checkColor: _background,
                    title: const Text('اس آیت کی مشق مکمل',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                    value: _practiceCompletedAyahs.contains(_selectedPracticeKey),
                    onChanged: _listening ? null : (value) => setState(() {
                      if (value == true) {
                        _practiceCompletedAyahs.add(_selectedPracticeKey);
                      } else {
                        _practiceCompletedAyahs.remove(_selectedPracticeKey);
                      }
                    }),
                  ),
                  const SizedBox(height: 7),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: _practiceCompletedAyahs.length / 148,
                      minHeight: 7,
                      backgroundColor: const Color(0xFF234747),
                      valueColor: const AlwaysStoppedAnimation<Color>(_teal),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _gold.withValues(alpha: .4)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(_status, textAlign: TextAlign.center,
                    style: const TextStyle(height: 1.6)),
                  if (_downloadProgress.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(_downloadProgress, textAlign: TextAlign.center,
                      style: const TextStyle(color: _teal)),
                  ],
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: busy || _listening ? null : _loadModel,
                    icon: busy
                      ? const SizedBox(width: 18, height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.download_rounded),
                    label: Text(busy ? 'تیاری جاری ہے…' : 'ماڈل ڈاؤن لوڈ / تیار کریں'),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    SelectableText(_error!,
                      style: const TextStyle(color: Colors.redAccent)),
                  ],
                  _buildModelDiagnostics(),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'اہم: خودکار شناخت ابھی تجرباتی ہے۔ یہ مستند قاری یا استاد کا متبادل نہیں۔',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, height: 1.6),
            ),
            const SizedBox(height: 8),
            const Text(
              'مفت خدمت، صدقۂ جاریہ',
              textAlign: TextAlign.center,
              style: TextStyle(color: _gold, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _selectorDropdown<T>({
  required T value,
  required List<DropdownMenuItem<T>> items,
  required ValueChanged<T?>? onChanged,
}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 7),
  decoration: BoxDecoration(
    color: const Color(0xFF0B3435),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: _gold.withValues(alpha: .65)),
  ),
  child: DropdownButton<T>(
    value: value,
    items: items,
    onChanged: onChanged,
    isExpanded: true,
    underline: const SizedBox.shrink(),
    dropdownColor: _surface,
    style: const TextStyle(color: Colors.white, fontSize: 12),
    iconEnabledColor: _gold,
  ),
);

Widget _miniAction(String label, IconData icon, VoidCallback onTap) =>
  FilledButton.tonal(
    style: FilledButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 10),
      backgroundColor: const Color(0xFF0B3435),
      foregroundColor: _teal,
      side: BorderSide(color: _gold.withValues(alpha: .6)),
      textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
    ),
    onPressed: onTap,
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 19), const SizedBox(height: 3), Text(label),
    ]),
  );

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
