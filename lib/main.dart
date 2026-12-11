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
      home: const ListeningHomePage(),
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
  bool _loading = false;
  bool _listening = false;
  String _heard = '';
  String _status = 'ماڈل ابھی لوڈ نہیں ہوا۔ پہلی مرتبہ انٹرنیٹ درکار ہوگا۔';
  String? _error;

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

  Future<void> _startListening() async {
    if (_loading || _listening) return;
    setState(() {
      _loading = true;
      _error = null;
      _heard = '';
      _status = 'Quran Lab ماڈل تیار کیا جا رہا ہے…';
    });

    try {
      final client = await _getClient();
      final model = await client.model();
      if (!mounted) return;
      setState(() {
        _loading = false;
        _listening = true;
        _status = 'اب تلاوت شروع کریں۔ خاموشی کے بعد سیشن خود ختم ہو جائے گا۔';
      });

      final session = await model.listen(
        options: const TajweedSessionOptions(endOnSilenceMs: 1500),
      );

      await for (final chunk in session.chunks) {
        if (!mounted) return;
        setState(() => _heard = chunk.decoded.text);
      }

      if (!mounted) return;
      setState(() {
        _listening = false;
        _status = 'تلاوت موصول ہوئی۔ فی الحال صرف سنی گئی آواز دکھائی جا رہی ہے؛ غلطی کا فیصلہ ابھی فعال نہیں۔';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _listening = false;
        _error = e.toString();
        _status = 'سیٹ اَپ یا مائیکروفون میں مسئلہ پیش آیا۔';
      });
    }
  }

  @override
  void dispose() {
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
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),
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
            const SizedBox(height: 28),
            Card(
              color: _surface,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(_status, textAlign: TextAlign.center),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: (_loading || _listening) ? null : _startListening,
                      icon: _loading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.mic),
                      label: Text(_loading ? 'تیاری جاری ہے…' : 'تلاوت شروع کریں'),
                    ),
                    if (_listening) ...[
                      const SizedBox(height: 12),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.graphic_eq, color: _teal),
                          SizedBox(width: 8),
                          Text('مائیکروفون فعال ہے'),
                        ],
                      ),
                    ],
                  ],
                ),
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
                _heard.isEmpty ? 'تلاوت کے بعد شناخت شدہ آواز یہاں ظاہر ہوگی۔' : _heard,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 22, height: 1.8),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.redAccent)),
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
          ],
        ),
      ),
    );
  }
}
