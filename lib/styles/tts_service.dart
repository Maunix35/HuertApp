import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static final FlutterTts _flutterTts = FlutterTts();
  static bool _initialized = false;

  static Future<void> _init() async {
    if (_initialized) return;
    await _flutterTts.setLanguage('es-MX');
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setSpeechRate(0.45);
    _initialized = true;
  }

  static Future<void> speak(String text) async {
    await _init();
    await _flutterTts.stop(); // detiene cualquier lectura anterior antes de iniciar una nueva
    await _flutterTts.speak(text);
  }

  static Future<void> stop() async {
    await _flutterTts.stop();
  }
}