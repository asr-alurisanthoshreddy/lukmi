import 'package:flutter_tts/flutter_tts.dart';

class TextToSpeechService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;
    try {
      await _flutterTts.setSpeechRate(0.48);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setPitch(1.0);
      _isInitialized = true;
    } catch (_) {}
  }

  static String _getTtsLanguageCode(String code) {
    switch (code.toLowerCase()) {
      case 'es':
        return 'es-ES';
      case 'fr':
        return 'fr-FR';
      case 'de':
        return 'de-DE';
      case 'hi':
        return 'hi-IN';
      case 'te':
        return 'te-IN';
      case 'ta':
        return 'ta-IN';
      case 'ar':
        return 'ar-SA';
      case 'zh':
        return 'zh-CN';
      case 'ja':
        return 'ja-JP';
      case 'pt':
        return 'pt-BR';
      case 'it':
        return 'it-IT';
      case 'ru':
        return 'ru-RU';
      default:
        return 'en-US';
    }
  }

  Future<bool> speak(String text, String languageCode, {Function? onComplete}) async {
    await init();
    try {
      final ttsLang = _getTtsLanguageCode(languageCode);
      await _flutterTts.setLanguage(ttsLang);

      if (onComplete != null) {
        _flutterTts.setCompletionHandler(() {
          onComplete();
        });
      }

      await _flutterTts.stop();
      await _flutterTts.speak(text);
      return true;
    } catch (_) {
      if (onComplete != null) {
        onComplete();
      }
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await _flutterTts.stop();
    } catch (_) {}
  }
}
