import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quranlab_tajweedformer/quranlab_tajweedformer.dart';
import 'services/arabic_word_alignment.dart';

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

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _tab = 2;

  void _openListening() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ListeningHomePage()),
    );
  }

  void _openFeature(String feature) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FeaturePlaceholderPage(feature: feature),
      ),
    );
  }

  void _selectTab(int index) {
    setState(() => _tab = index);
    switch (index) {
      case 0:
        _openFeature('کارکردگی رپورٹ');
        break;
      case 1:
        _openFeature('استاد کا حصہ');
        break;
      case 2:
        break;
      case 3:
        _openListening();
        break;
      case 4:
        _openFeature('ترتیبات');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF041F20),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildHeader(),
                  const SizedBox(height: 22),
                  _buildWelcome(),
                  const SizedBox(height: 20),
                  _buildFeatureGrid(),
                  const SizedBox(height: 18),
                  _buildSettingsBanner(),
                  const SizedBox(height: 20),
                  _buildFooter(),
                  const SizedBox(height: 14),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 17, 18, 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF11695E), Color(0xFF073C3B), Color(0xFF052B2C)],
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: _gold.withValues(alpha: .8), width: 1.4),
        boxShadow: [
          BoxShadow(color: _gold.withValues(alpha: .10), blurRadius: 22, spreadRadius: 1),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _headerIcon(Icons.menu_book_rounded, 'قرآن'),
              const Icon(Icons.star_rounded, color: _gold, size: 18),
              const Icon(Icons.nightlight_round, color: _gold, size: 25),
              const Icon(Icons.auto_awesome, color: Color(0xFFFFE8B0), size: 20),
              const Icon(Icons.nightlight_round, color: _gold, size: 25),
              const Icon(Icons.star_rounded, color: _gold, size: 18),
              _headerIcon(Icons.settings_rounded, 'ترتیبات'),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF052F30),
              border: Border.all(color: _gold, width: 1.7),
              boxShadow: [BoxShadow(color: _gold.withValues(alpha: .18), blurRadius: 18)],
            ),
            child: const Icon(Icons.menu_book_rounded, color: Color(0xFFFFE6A3), size: 43),
          ),
          const SizedBox(height: 8),
          const Text('سَمِیعُ الْقُرْآن', textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFFFE8B0), fontSize: 29,
              fontWeight: FontWeight.bold, height: 1.5)),
          const Text('سمیع القرآن', textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 22,
              fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text('حفظِ قرآن میں آپ کا معاون',
            style: TextStyle(color: Color(0xFFC5E5D9), fontSize: 13)),
        ],
      ),
    );
  }

  Widget _headerIcon(IconData icon, String label) {
    return Tooltip(
      message: label,
      child: Icon(icon, color: const Color(0xFFFFE8B0), size: 22),
    );
  }

  Widget _buildWelcome() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text('السلام علیکم ورحمۃ اللہ', textAlign: TextAlign.right,
                style: TextStyle(color: Color(0xFFFFE6A3), fontSize: 18,
                  fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('آئیے قرآنِ کریم سے اپنا تعلق مضبوط بنائیں',
                textAlign: TextAlign.right,
                style: TextStyle(color: Color(0xFFB7D6CF), fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: const Color(0xFF104B46),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: _gold.withValues(alpha: .65)),
          ),
          child: const Icon(Icons.wb_twilight_rounded, color: _gold, size: 26),
        ),
      ],
    );
  }

  Widget _buildFeatureGrid() {
    final features = <_DashboardFeature>[
      _DashboardFeature('حفظ سنائیں', 'اپنی تلاوت ریکارڈ کریں', Icons.mic_rounded,
        const Color(0xFF1B7768), _openListening),
      _DashboardFeature('قرآن پڑھیں', 'قرآنِ کریم کا مطالعہ', Icons.menu_book_rounded,
        const Color(0xFF8A6A32), () => _openFeature('قرآن پڑھیں')),
      _DashboardFeature('سبق دہرائیں', 'سبق، سبقی اور منزل', Icons.replay_rounded,
        const Color(0xFF356D82), () => _openFeature('سبق دہرائیں')),
      _DashboardFeature('ترجمہ و تفسیر', 'معانی اور تشریح', Icons.auto_stories_rounded,
        const Color(0xFF76603B), () => _openFeature('ترجمہ و تفسیر')),
      _DashboardFeature('کارکردگی رپورٹ', 'اپنی پیش رفت دیکھیں', Icons.insights_rounded,
        const Color(0xFF286B61), () => _openFeature('کارکردگی رپورٹ')),
      _DashboardFeature('استاد کا حصہ', 'طلبہ کی رہنمائی', Icons.school_rounded,
        const Color(0xFF62558A), () => _openFeature('استاد کا حصہ')),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: features.map((feature) => SizedBox(
            width: width,
            height: 132,
            child: _DashboardCard(feature: feature),
          )).toList(),
        );
      },
    );
  }

  Widget _buildSettingsBanner() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openFeature('ترتیبات'),
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF9B783D), Color(0xFF5F4928), Color(0xFF263D35)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _gold, width: 1),
          ),
          child: Row(
            children: [
              const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 28),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('ترتیبات اور ذاتی ترجیحات',
                      style: TextStyle(color: Colors.white, fontSize: 15,
                        fontWeight: FontWeight.bold)),
                    SizedBox(height: 3),
                    Text('رسم الخط، آواز اور ایپ کی ترجیحات',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Color(0xFFFFEBC5), fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.tune_rounded, color: Color(0xFFFFE6A3), size: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Container(height: 1, color: _gold.withValues(alpha: .35)),
        const SizedBox(height: 12),
        const Text('زَرّار ڈیجیٹل آرٹ', textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFFFFE6A3), fontSize: 13,
            fontWeight: FontWeight.w600)),
        const SizedBox(height: 3),
        const Text('صدقۂ جاریہ — بغیر اشتہارات، مکمل مفت',
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFF9CC8BD), fontSize: 11)),
      ],
    );
  }

  Widget _buildBottomNavigation() {
    const items = [
      (Icons.insights_rounded, 'رپورٹ'),
      (Icons.school_rounded, 'استاد'),
      (Icons.home_rounded, 'ہوم'),
      (Icons.menu_book_rounded, 'قرآن'),
      (Icons.settings_rounded, 'ترتیبات'),
    ];
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF062B2B),
        border: Border(top: BorderSide(color: _gold.withValues(alpha: .55))),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => _selectTab(i),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(items[i].$1,
                          color: _tab == i ? _gold : const Color(0xFF9ABDB5),
                          size: _tab == i ? 25 : 22),
                        const SizedBox(height: 3),
                        Text(items[i].$2,
                          style: TextStyle(
                            color: _tab == i ? _gold : const Color(0xFF9ABDB5),
                            fontSize: 10,
                            fontWeight: _tab == i ? FontWeight.bold : FontWeight.normal)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardFeature {
  const _DashboardFeature(this.title, this.subtitle, this.icon, this.color, this.onTap);
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.feature});
  final _DashboardFeature feature;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: feature.onTap,
        borderRadius: BorderRadius.circular(21),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [feature.color, const Color(0xFF073B38)],
            ),
            borderRadius: BorderRadius.circular(21),
            border: Border.all(color: const Color(0xFFD8B76A), width: 1.05),
            boxShadow: [
              BoxShadow(color: feature.color.withValues(alpha: .20),
                blurRadius: 12, offset: const Offset(0, 5)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: .16),
                    border: Border.all(color: const Color(0xFFFFE7A5).withValues(alpha: .75)),
                  ),
                  child: Icon(feature.icon, color: const Color(0xFFFFE7A5), size: 25),
                ),
                const SizedBox(height: 8),
                Text(feature.title, textAlign: TextAlign.center,
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 14,
                    fontWeight: FontWeight.bold)),
                const SizedBox(height: 3),
                Text(feature.subtitle, textAlign: TextAlign.center,
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFFC1DCD4), fontSize: 10)),
              ],
            ),
          ),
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
  final Stopwatch _takeStopwatch = Stopwatch();
  Timer? _takeClock;
  Duration _takeElapsed = Duration.zero;
  TajweedHeads? _completedHeads;
  bool _referenceReady = false;
  final Map<int, Map<int, String>> _quranAyahs = <int, Map<int, String>>{};
  List<Map<String, dynamic>> _surahs = const [];
  bool _quranTextLoading = true;
  String? _quranTextError;
  String _heard = '';
  List<WordMatch> _wordMatches = const <WordMatch>[];
  String _status = 'پہلی مرتبہ ماڈل ڈاؤن لوڈ کرنے کے لیے انٹرنیٹ درکار ہوگا۔';
  String _downloadProgress = '';
  String? _error;
  int _selectedSurah = 1;
  int _selectedAyah = 1;
  int _selectedWordIndex = 0;
  final Set<String> _practiceCompletedAyahs = <String>{};
  String get _selectedPracticeKey => '$_selectedSurah:$_selectedAyah';
  int get _currentSurahCompletedCount => _practiceCompletedAyahs
      .where((key) => key.startsWith('$_selectedSurah:')).length;

  Future<void> _loadPracticeProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList('completed_quran_ayahs_v1') ?? const <String>[];
      final surah = prefs.getInt('last_practice_surah_v1') ?? 1;
      final ayah = prefs.getInt('last_practice_ayah_v1') ?? 1;
      if (!mounted) return;
      setState(() {
        _practiceCompletedAyahs
          ..clear()
          ..addAll(saved);
        if (surah >= 1 && surah <= 114) {
          _selectedSurah = surah;
          final count = _surahs[surah - 1]['ayahCount'] as int;
          _selectedAyah = ayah.clamp(1, count).toInt();
        }
      });
    } catch (_) {
      // Keep practice available if local storage cannot be read.
    }
  }

  Future<void> _savePracticeProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        'completed_quran_ayahs_v1',
        _practiceCompletedAyahs.toList()..sort(),
      );
      await prefs.setInt('last_practice_surah_v1', _selectedSurah);
      await prefs.setInt('last_practice_ayah_v1', _selectedAyah);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'پیش رفت محفوظ نہیں ہو سکی؛ فون کی اسٹوریج چیک کریں۔');
      }
    }
  }

  Future<void> _toggleCurrentAyahCompletion() async {
    if (_practiceCompletedAyahs.contains(_selectedPracticeKey)) {
      _practiceCompletedAyahs.remove(_selectedPracticeKey);
    } else {
      _practiceCompletedAyahs.add(_selectedPracticeKey);
    }
    if (mounted) setState(() {});
    await _savePracticeProgress();
  }
  @override
  void initState() {
    super.initState();
    _loadFullQuranText();
  }

  Future<void> _loadFullQuranText() async {
    try {
      final raw = await rootBundle.loadString('assets/quran/quran-uthmani-v1.1.txt');
      final metadataRaw = await rootBundle.loadString('assets/quran/surah_metadata.json');
      final metadata = jsonDecode(metadataRaw) as Map<String, dynamic>;
      final surahs = (metadata['surahs'] as List).cast<Map<String, dynamic>>();
      final parsed = <int, Map<int, String>>{};
      var totalAyahs = 0;
      for (final line in raw.split('\n')) {
        if (line.isEmpty || line.startsWith('#')) continue;
        final parts = line.split('|');
        if (parts.length < 3) {
          throw FormatException('Invalid Quran data row.');
        }
        final surah = int.parse(parts[0]);
        final ayah = int.parse(parts[1]);
        final text = parts.sublist(2).join('|');
        if (surah < 1 || surah > 114 || ayah < 1 || text.isEmpty) {
          throw FormatException('Invalid Quran reference $surah:$ayah.');
        }
        final chapter = parsed.putIfAbsent(surah, () => <int, String>{});
        if (chapter.containsKey(ayah)) {
          throw FormatException('Duplicate Quran reference $surah:$ayah.');
        }
        chapter[ayah] = text;
        totalAyahs++;
      }
      if (surahs.length != 114 || totalAyahs != 6236 || parsed.length != 114) {
        throw FormatException(
          'Quran coverage mismatch: ${surahs.length} surahs, $totalAyahs ayahs.',
        );
      }
      for (final surah in surahs) {
        final number = surah['number'] as int;
        final count = surah['ayahCount'] as int;
        if (parsed[number]?.length != count) {
          throw FormatException('Ayah count mismatch in surah $number.');
        }
      }
      if (!mounted) return;
      setState(() {
        _quranAyahs
          ..clear()
          ..addAll(parsed);
        _surahs = surahs;
        _quranTextLoading = false;
        _quranTextError = null;
        _selectedAyah = _selectedAyah.clamp(1, _surahs[_selectedSurah - 1]['ayahCount'] as int).toInt();
      });
      await _loadPracticeProgress();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _quranTextLoading = false;
        _quranTextError = error.toString();
      });
    }
  }

  String _formatTakeTime(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _startTakeClock() {
    _takeClock?.cancel();
    _takeStopwatch
      ..reset()
      ..start();
    setState(() => _takeElapsed = Duration.zero);
    _takeClock = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || !_listening) return;
      setState(() => _takeElapsed = _takeStopwatch.elapsed);
    });
  }

  void _stopTakeClock() {
    _takeStopwatch.stop();
    _takeClock?.cancel();
    _takeClock = null;
    _takeElapsed = _takeStopwatch.elapsed;
  }

  String? get _selectedAyahText => _quranAyahs[_selectedSurah]?[_selectedAyah];

  List<String> get _selectedAyahWords {
    final text = _selectedAyahText?.trim();
    if (text == null || text.isEmpty) return const <String>[];
    return text.split(RegExp(r'\s+'));
  }

  static const List<(int, int)> _juzStarts = [
    (1, 1), (2, 142), (2, 253), (3, 93), (4, 24),
    (4, 148), (5, 82), (6, 111), (7, 88), (8, 41),
    (9, 93), (11, 6), (12, 53), (15, 1), (17, 1),
    (18, 75), (21, 1), (23, 1), (25, 21), (27, 56),
    (29, 46), (33, 31), (36, 28), (39, 32), (41, 47),
    (46, 1), (51, 31), (58, 1), (67, 1), (78, 1),
  ];

  int get _selectedJuz {
    var juz = 1;
    for (var i = 0; i < _juzStarts.length; i++) {
      final start = _juzStarts[i];
      if (_selectedSurah > start.$1 ||
          (_selectedSurah == start.$1 && _selectedAyah >= start.$2)) {
        juz = i + 1;
      } else {
        break;
      }
    }
    return juz;
  }

  void _selectJuz(int juz) {
    final start = _juzStarts[juz - 1];
    setState(() {
      _selectedSurah = start.$1;
      _selectedAyah = start.$2;
      _selectedWordIndex = 0;
      _heard = '';
      _wordMatches = const <WordMatch>[];
    });
    _savePracticeProgress();
  }

  int get _selectedSurahAyahCount {
    if (_selectedSurah < 1 || _selectedSurah > _surahs.length) return 0;
    return _surahs[_selectedSurah - 1]['ayahCount'] as int;
  }

  String get _selectedSurahName {
    if (_selectedSurah < 1 || _selectedSurah > _surahs.length) return '';
    return _surahs[_selectedSurah - 1]['nameArabic'] as String;
  }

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
    if (reference != null) {
      try {
        await reference.fetch();
        // Reference pack availability is not equivalent to full-corpus coverage.
        // Keep correction/coverage status disabled until each requested ayah is
        // independently validated against the pack and the scoring engine.
        referenceReady = false;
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
      _wordMatches = const <WordMatch>[];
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
        endOnSilenceMs: 4000,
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

      _startTakeClock();
      await for (final chunk in session.chunks) {
        if (!mounted) return;
        setState(() {
          _heard = chunk.decoded.text;
        });
      }

      // Finish returns whole-take heads for a future calibrated assessment.
      // Never score the per-chunk heads or decoded text as a correction.
      final takeHeads = _finishRequested
          ? _completedHeads!
          : await session.finish();
      final finalDecoded = takeHeads.decoded();
      final alignment = _selectedAyahText == null
          ? const <WordMatch>[]
          : ArabicWordAlignment.align(
              referenceAyah: _selectedAyahText!,
              recognizedArabicText: finalDecoded.text,
            );
      if (!mounted) return;
      _stopTakeClock();
      setState(() {
        _wordMatches = alignment;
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
      _stopTakeClock();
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

  @override
  void dispose() {
    _takeClock?.cancel();
    _takeStopwatch.stop();
    _activeSession?.cancel();
    _model = null;
    _client = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final busy = _loading || _downloading;
    final ayahCount = _selectedSurahAyahCount;
    final done = _currentSurahCompletedCount;
    final progress = ayahCount == 0 ? 0.0 : done / ayahCount;
    return Scaffold(
      backgroundColor: const Color(0xFF032C2B),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF08776A), Color(0xFF06423F), Color(0xFF032522)],
                  begin: Alignment.topCenter, end: Alignment.bottomCenter),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(104), bottom: Radius.circular(24)),
                border: Border.all(color: _gold, width: 2),
                boxShadow: [BoxShadow(color: _teal.withValues(alpha: .28), blurRadius: 22)],
              ),
              child: Column(children: [
                Row(children: [
                  IconButton(
                    tooltip: 'واپس',
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: _gold)),
                  const Spacer(),
                  const Icon(Icons.nightlight_round, color: _gold, size: 24),
                  const SizedBox(width: 9),
                  const Icon(Icons.menu_book_rounded, color: Colors.white, size: 48),
                  const SizedBox(width: 9),
                  const Icon(Icons.nightlight_round, color: _gold, size: 24),
                  const Spacer(),
                  IconButton(
                    tooltip: 'ہوم',
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.home_rounded, color: _gold)),
                ]),
                const Text('سمیع القرآن', textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 29,
                    fontWeight: FontWeight.bold, height: 1.3)),
                const Text('SAMEE-UL-QURAN', style: TextStyle(
                  color: _gold, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: _gold, width: 1.4),
                    color: const Color(0xFF07524B)),
                  child: const Text('قرآن سنیں، سیکھیں اور حفظ میں معاونت پائیں',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFFFFF1C2), fontSize: 13,
                      fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(child: _selectorDropdown<int>(
                    value: _selectedJuz,
                    items: List.generate(30, (i) => DropdownMenuItem(
                      value: i + 1, child: Text('پارہ ${i + 1}'))),
                    onChanged: _listening || busy ? null : (value) {
                      if (value != null) _selectJuz(value);
                    },
                  )),
                  const SizedBox(width: 6),
                  Expanded(flex: 2, child: _selectorDropdown<int>(
                    value: _selectedSurah,
                    items: _surahs.map((surah) {
                      final number = surah['number'] as int;
                      final name = surah['nameArabic'] as String;
                      return DropdownMenuItem(value: number, child: Text(name,
                        overflow: TextOverflow.ellipsis));
                    }).toList(growable: false),
                    onChanged: _listening || busy ? null : (value) {
                      if (value == null) return;
                      setState(() {
                        _selectedSurah = value; _selectedAyah = 1; _selectedWordIndex = 0;
                        _heard = '';
                        _wordMatches = const <WordMatch>[];
                      });
                      _savePracticeProgress();
                    },
                  )),
                  const SizedBox(width: 6),
                  Expanded(child: _selectorDropdown<int>(
                    value: _selectedAyah,
                    items: List.generate(ayahCount, (i) =>
                      DropdownMenuItem(value: i + 1, child: Text('آیت ${i + 1}'))),
                    onChanged: _listening || busy ? null : (value) {
                      if (value == null) return;
                      setState(() {
                        _selectedAyah = value; _selectedWordIndex = 0; _heard = '';
                        _wordMatches = const <WordMatch>[];
                      });
                      _savePracticeProgress();
                    },
                  )),
                ]),
                const SizedBox(height: 14),
                _ornatePanel(
                  child: Column(children: [
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.auto_awesome, color: _gold, size: 17),
                      const SizedBox(width: 8),
                      Text('سورۃ $_selectedSurahName',
                        style: const TextStyle(color: _gold, fontSize: 19,
                          fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      const Icon(Icons.auto_awesome, color: _gold, size: 17),
                    ]),
                    const SizedBox(height: 8),
                    Align(alignment: Alignment.centerLeft,
                      child: Text('آیت $_selectedAyah / $ayahCount',
                        style: const TextStyle(color: _gold, fontSize: 12))),
                    const SizedBox(height: 12),
                    if (_quranTextLoading)
                      const Padding(padding: EdgeInsets.all(22),
                        child: CircularProgressIndicator(color: _teal))
                    else if (_selectedAyahText != null)
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 5,
                          runSpacing: 9,
                          children: [
                            for (final entry in _selectedAyahText!.split(' ').asMap().entries)
                              InkWell(
                                borderRadius: BorderRadius.circular(13),
                                onTap: () => setState(() => _selectedWordIndex = entry.key),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: _selectedWordIndex == entry.key
                                      ? const Color(0xFF087D69).withValues(alpha: .48)
                                      : Colors.transparent,
                                    borderRadius: BorderRadius.circular(13),
                                    border: _selectedWordIndex == entry.key
                                      ? Border.all(color: const Color(0xFF65FFD0), width: 2)
                                      : Border.all(color: Colors.transparent),
                                    boxShadow: _selectedWordIndex == entry.key
                                      ? [
                                          BoxShadow(color: const Color(0xFF00F5B8).withValues(alpha: .72), blurRadius: 19, spreadRadius: 2),
                                          BoxShadow(color: _teal.withValues(alpha: .42), blurRadius: 30),
                                        ]
                                      : const [],
                                  ),
                                  child: Text(entry.value,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: _selectedWordIndex == entry.key
                                        ? const Color(0xFFEFFFF8)
                                        : Colors.white,
                                      fontSize: 30,
                                      height: 1.7,
                                      fontWeight: FontWeight.w700,
                                      shadows: _selectedWordIndex == entry.key
                                        ? const [
                                            Shadow(color: Color(0xFF00F5B8), blurRadius: 16),
                                            Shadow(color: Color(0xFF00F5B8), blurRadius: 28),
                                          ]
                                        : const [],
                                    )),
                                ),
                              ),
                          ],
                        ),
                      )
                    else
                      Text('قرآنی متن دستیاب نہیں: ${_quranTextError ?? ''}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.orangeAccent)),
                    const SizedBox(height: 10),
                    Wrap(alignment: WrapAlignment.center, spacing: 7, runSpacing: 7,
                      children: [
                        for (final n in _ayahQuickNumbers(ayahCount))
                          InkWell(
                            borderRadius: BorderRadius.circular(24),
                            onTap: _listening || busy ? null : () => setState(() {
                              _selectedAyah = n; _selectedWordIndex = 0; _heard = '';
                            }),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: 30, height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: n == _selectedAyah ? _teal : Colors.transparent,
                                border: Border.all(color: n == _selectedAyah ? _gold : _teal),
                              ),
                              child: Text('$n', style: TextStyle(
                                color: n == _selectedAyah ? _background : Colors.white,
                                fontSize: 11, fontWeight: FontWeight.bold)),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_selectedAyahWords.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF063B38),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: _teal.withValues(alpha: .65))),
                        child: Column(children: [
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              for (var i = 0; i < _selectedAyahWords.length; i++) ...[
                                InkWell(
                                  onTap: () => setState(() => _selectedWordIndex = i),
                                  borderRadius: BorderRadius.circular(20),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 180),
                                    width: 20, height: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: i < _selectedWordIndex
                                        ? Colors.greenAccent
                                        : (i == _selectedWordIndex ? _teal : Colors.transparent),
                                      border: Border.all(
                                        color: i <= _selectedWordIndex ? _gold : Colors.white54,
                                        width: 1.2),
                                      boxShadow: i == _selectedWordIndex
                                        ? [BoxShadow(color: _teal.withValues(alpha: .65), blurRadius: 10)]
                                        : const []),
                                    child: i < _selectedWordIndex
                                      ? const Icon(Icons.check, size: 13, color: Color(0xFF063B38))
                                      : null,
                                  ),
                                ),
                                if (i != _selectedAyahWords.length - 1)
                                  Expanded(child: Container(
                                    height: 2,
                                    color: i < _selectedWordIndex ? Colors.greenAccent : Colors.white30)),
                              ],
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text('لفظ کی پیش رفت  •  ${_selectedWordIndex + 1} / ${_selectedAyahWords.length}',
                            style: const TextStyle(color: Colors.white70, fontSize: 10)),
                        ]),
                      ),
                    const SizedBox(height: 10),
                Row(children: [
                  Expanded(child: OutlinedButton.icon(
                    onPressed: _selectedWordIndex > 0
                      ? () => setState(() => _selectedWordIndex--)
                      : null,
                    icon: const Icon(Icons.chevron_right_rounded),
                    label: const Text('پچھلا لفظ'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _gold,
                      side: const BorderSide(color: _gold),
                    ),
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: OutlinedButton.icon(
                    onPressed: _selectedAyahText != null &&
                      _selectedWordIndex < _selectedAyahWords.length - 1
                      ? () => setState(() => _selectedWordIndex++)
                      : null,
                    icon: const Icon(Icons.chevron_left_rounded),
                    label: const Text('اگلا لفظ'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _gold,
                      side: const BorderSide(color: _gold),
                    ),
                  )),
                ]),
                const SizedBox(height: 9),
                Text(
                  _selectedAyahText == null ? '' :
                    'منتخب لفظ: ${_selectedWordIndex + 1} / ${_selectedAyahWords.length}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: _teal, fontSize: 12),
                ),
                const SizedBox(height: 9),
                    const Text('قرآنی متن: Tanzil Project — Uthmani 1.1 | CC BY 3.0 | tanzil.net',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _teal, fontSize: 9)),
                  ]),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.fromLTRB(8, 12, 8, 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF062B2D),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _teal.withValues(alpha: .8), width: 1.2),
                    boxShadow: [BoxShadow(color: _teal.withValues(alpha: .12), blurRadius: 12)],
                  ),
                  child: Column(children: [
                    SizedBox(height: 80, child: Stack(alignment: Alignment.center, children: [
                      Positioned.fill(child: _LiveSoundWave(active: _listening)),
                      Container(
                        width: 70, height: 70,
                        decoration: BoxDecoration(shape: BoxShape.circle,
                          gradient: const LinearGradient(colors: [Color(0xFF0A665B), Color(0xFF032C2B)]),
                          border: Border.all(color: _gold, width: 2.5),
                          boxShadow: [BoxShadow(color: _teal.withValues(alpha: .35), blurRadius: 15)]),
                        child: Icon(_listening ? Icons.graphic_eq_rounded : Icons.mic_rounded,
                          color: _gold, size: 38),
                      ),
                    ])),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF032C2B),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: _teal, width: 1.3)),
                      child: Text(_listening
                        ? '● ریکارڈنگ جاری ہے  ${_formatTakeTime(_takeElapsed)}'
                        : (_heard.isNotEmpty
                          ? 'ریکارڈنگ مکمل  ${_formatTakeTime(_takeElapsed)}'
                          : 'مائیکروفون سے تلاوت شروع کریں'),
                        style: const TextStyle(color: Colors.white, fontSize: 13)),
                    ),
                  ]),
                ),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: _miniAction(
                    'دوبارہ پڑھیں', Icons.replay_rounded,
                    () => _runTake(useSample: false),
                    enabled: !_loading && !_downloading && !_listening)),
                  const SizedBox(width: 7),
                  Expanded(child: _miniAction(
                    'نمونہ سنیں', Icons.play_arrow_rounded,
                    () => _runTake(useSample: true),
                    enabled: !_loading && !_downloading && !_listening)),
                  const SizedBox(width: 7),
                  Expanded(child: _miniAction(
                    _listening ? 'ریکارڈنگ ختم' : 'حفظ سنائیں',
                    _listening ? Icons.stop_circle_rounded : Icons.mic_rounded,
                    _listening ? _stopTake : () => _runTake(useSample: false),
                    enabled: _listening || (!_loading && !_downloading))),
                  const SizedBox(width: 7),
                  Expanded(child: _miniAction(
                    'مشق مکمل', Icons.check_circle_outline_rounded,
                    () => _toggleCurrentAyahCompletion(),
                    enabled: !_loading && !_downloading && !_listening)),
                ]),
                const SizedBox(height: 14),
                _ornatePanel(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Row(children: [
                      const Expanded(child: Text('براہِ راست تجزیہ (Live Feedback)',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: _gold, fontSize: 16, fontWeight: FontWeight.bold))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A5148),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: _gold.withValues(alpha: .7))),
                        child: Text(_listening ? 'سن رہا ہے' : (_heard.isNotEmpty ? 'آواز موصول' : 'تیار'),
                          style: const TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                    ]),
                    const Divider(color: _gold, height: 18),
                    Row(children: [
                      Container(
                        width: 92, height: 92,
                        decoration: BoxDecoration(
                          color: const Color(0xFF073D35),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: _gold, width: 1.5),
                          boxShadow: [BoxShadow(color: _teal.withValues(alpha: .18), blurRadius: 12)]),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          const Icon(Icons.verified_user_outlined, color: _teal, size: 27),
                          const SizedBox(height: 5),
                          Text(_heard.isNotEmpty ? 'موصول' : 'زیرِ سماعت',
                            style: const TextStyle(color: Colors.white, fontSize: 11)),
                        ]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        _feedbackLine('مائیکروفون', _listening ? 'تلاوت سن رہا ہے' : (_heard.isNotEmpty ? 'ریکارڈنگ موصول ہوئی' : 'ابھی شروع نہیں ہوئی'),
                          _listening || _heard.isNotEmpty),
                        const SizedBox(height: 8),
                        _feedbackLine('قرآنی متن', _selectedAyahText == null ? 'متن دستیاب نہیں' : 'منتخب آیت لوڈ ہے',
                          _selectedAyahText != null),
                        const SizedBox(height: 8),
                        _feedbackLine('تجوید کی جانچ', 'خودکار تصدیق ابھی فعال نہیں',
                          false, warning: true),
                      ])),
                    ]),
                    const SizedBox(height: 10),
                    Text(
                      _selectedAyahText == null ? 'آیت منتخب کریں۔' :
                        'منتخب لفظ: ${_selectedAyahWords[_selectedWordIndex.clamp(0, _selectedAyahWords.length - 1).toInt()]}',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: Color(0xFFFFE7A0), fontSize: 19, height: 1.7)),
                    const Text(
                      'لفظ کی ہائی لائٹ فی الحال دستی انتخاب ہے۔ ذیل کی مطابقت صرف اسی وقت دکھائی جاتی ہے جب شناختی نظام عربی رسم الخط میں متن دے؛ یہ تجوید یا تلفظ کی تصدیق نہیں۔',
                      textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.white60, fontSize: 10, height: 1.5)),
                    if (_wordMatches.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'عربی متن کی ابتدائی لفظی مطابقت: ${_wordMatches.where((m) => m.isMatched).length} / ${_wordMatches.length}',
                          textAlign: TextAlign.right,
                          style: const TextStyle(color: _teal, fontSize: 12,
                            fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Wrap(
                          alignment: WrapAlignment.end,
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final match in _wordMatches)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 5),
                                decoration: BoxDecoration(
                                  color: match.isMatched
                                      ? const Color(0xFF145A49)
                                      : const Color(0xFF68452F),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: match.isMatched ? _teal : _gold),
                                ),
                                child: Text(
                                  match.referenceWord,
                                  style: const TextStyle(
                                    color: Colors.white, fontSize: 16),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'یہ صرف متن کی ترتیب وار مماثلت ہے؛ اسے درست تلاوت یا تجوید کا اسکور نہ سمجھیں۔',
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white60, fontSize: 10),
                      ),
                    ],
                    if (_error != null) ...[
                      const SizedBox(height: 8),
                      Text(_error!, textAlign: TextAlign.right,
                        style: const TextStyle(color: Colors.orangeAccent, fontSize: 12)),
                    ],
                  ]),
                ),
                const SizedBox(height: 12),
                _ornatePanel(
                  child: Column(children: [
                    Row(children: [
                      const Text('آیت کی پیش رفت', style: TextStyle(color: _gold, fontSize: 15)),
                      const Spacer(),
                      Text('$_selectedAyah / $ayahCount',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ]),
                    const SizedBox(height: 9),
                    ClipRRect(borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(value: progress, minHeight: 8,
                        backgroundColor: const Color(0xFF244746),
                        valueColor: const AlwaysStoppedAnimation<Color>(_teal))),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(child: Text('مشق مکمل: $done / $ayahCount آیات  •  ${(progress * 100).round()}٪',
                        style: const TextStyle(color: Colors.white70, fontSize: 12))),
                      TextButton.icon(
                        onPressed: _listening ? null : _toggleCurrentAyahCompletion,
                        icon: Icon(_practiceCompletedAyahs.contains(_selectedPracticeKey)
                          ? Icons.check_circle : Icons.radio_button_unchecked,
                          color: _teal),
                        label: Text(_practiceCompletedAyahs.contains(_selectedPracticeKey)
                          ? 'مکمل نشان زد' : 'مشق مکمل کریں',
                          style: const TextStyle(color: _teal)),
                      ),
                    ]),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            _ornatePanel(
              child: Column(children: [
                Text(_status, textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, height: 1.6)),
                if (_downloadProgress.isNotEmpty) ...[
                  const SizedBox(height: 7),
                  Text(_downloadProgress, textAlign: TextAlign.center,
                    style: const TextStyle(color: _teal)),
                ],
                const SizedBox(height: 10),
                SizedBox(width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: busy || _listening ? null : _loadModel,
                    icon: busy ? const SizedBox(width: 18, height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.download_rounded),
                    label: Text(busy ? 'تیاری جاری ہے…' : 'آواز شناخت کرنے والا ماڈل تیار کریں'),
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0A5A50),
                      foregroundColor: Colors.white, side: const BorderSide(color: _gold)),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            const Text('مفت خدمت، صدقۂ جاریہ',
              textAlign: TextAlign.center,
              style: TextStyle(color: _gold, fontSize: 14, height: 1.8)),
            const Text('تلاوت کی رہنمائی کے لیے مستند استاد سے رجوع کریں۔',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  List<int> _ayahQuickNumbers(int count) {
    if (count <= 12) return List<int>.generate(count, (i) => i + 1);
    final start = ((_selectedAyah - 1) ~/ 12) * 12 + 1;
    final end = math.min(start + 11, count);
    return List<int>.generate(end - start + 1, (i) => start + i);
  }

}


Widget _feedbackLine(String title, String detail, bool ok, {bool warning = false}) => Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    Icon(warning ? Icons.info_rounded : (ok ? Icons.check_circle : Icons.radio_button_unchecked),
      color: warning ? Colors.amber : (ok ? Colors.greenAccent : Colors.white38), size: 17),
    const SizedBox(width: 6),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
      Text(detail, textAlign: TextAlign.right,
        style: TextStyle(color: warning ? Colors.amber : Colors.white70, fontSize: 10)),
    ])),
  ],
);

Widget _ornatePanel({required Widget child}) => Container(
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF063D39), Color(0xFF032B2C), Color(0xFF06413A)],
    ),
    borderRadius: BorderRadius.circular(22),
    boxShadow: [
      BoxShadow(color: const Color(0xFF00E6B1).withValues(alpha: .12), blurRadius: 16),
      BoxShadow(color: _gold.withValues(alpha: .12), blurRadius: 8),
    ],
  ),
  child: CustomPaint(
    foregroundPainter: const _IslamicGoldFramePainter(),
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: child,
    ),
  ),
);

class _IslamicGoldFramePainter extends CustomPainter {
  const _IslamicGoldFramePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final gold = Paint()
      ..color = _gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35;
    final glow = Paint()
      ..color = const Color(0xFF00DFA9).withValues(alpha: .24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(1.5, 1.5, size.width - 3, size.height - 3),
      const Radius.circular(21),
    );
    canvas.drawRRect(rect, glow);
    canvas.drawRRect(rect, gold);

    // Mirrored ornamental corner tracery inspired by the approved reference.
    for (final sx in <double>[1, -1]) {
      for (final sy in <double>[1, -1]) {
        canvas.save();
        canvas.translate(sx < 0 ? size.width : 0, sy < 0 ? size.height : 0);
        canvas.scale(sx, sy);
        final ornament = Path()
          ..moveTo(13, 54)
          ..cubicTo(18, 34, 31, 18, 54, 13)
          ..cubicTo(43, 27, 37, 38, 13, 54)
          ..moveTo(17, 43)
          ..cubicTo(30, 42, 40, 32, 43, 17)
          ..moveTo(25, 52)
          ..cubicTo(34, 47, 47, 34, 52, 25)
          ..moveTo(12, 30)
          ..cubicTo(20, 30, 27, 24, 30, 12)
          ..moveTo(34, 12)
          ..cubicTo(35, 22, 43, 29, 54, 30);
        canvas.drawPath(ornament, gold..strokeWidth = 1.05);
        final dot = Paint()..color = _gold;
        canvas.drawCircle(const Offset(18, 18), 2, dot);
        canvas.drawCircle(const Offset(30, 30), 1.6, dot);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _IslamicGoldFramePainter oldDelegate) => false;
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

Widget _miniAction(
  String label,
  IconData icon,
  VoidCallback onTap, {
  bool enabled = true,
}) =>
  FilledButton.tonal(
    style: FilledButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 10),
      backgroundColor: const Color(0xFF0B3435),
      foregroundColor: _teal,
      disabledForegroundColor: Colors.white30,
      disabledBackgroundColor: const Color(0xFF082829),
      side: BorderSide(color: _gold.withValues(alpha: enabled ? .6 : .22)),
      textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
    ),
    onPressed: enabled ? onTap : null,
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 19), const SizedBox(height: 3), Text(label),
    ]),
  );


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
