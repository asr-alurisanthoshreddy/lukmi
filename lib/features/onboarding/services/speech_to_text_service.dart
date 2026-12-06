import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isAvailable = false;

  bool get isListening => _speech.isListening;
  bool get isAvailable => _isAvailable;

  Future<bool> init({Function(String status)? onStatus}) async {
    if (_isAvailable) return true;
    try {
      _isAvailable = await _speech.initialize(
        onError: (val) {},
        onStatus: (status) {
          if (onStatus != null) {
            onStatus(status);
          }
        },
      );
      return _isAvailable;
    } catch (_) {
      _isAvailable = false;
      return false;
    }
  }

  static String _getSttLocaleId(String code) {
    switch (code.toLowerCase()) {
      case 'es':
        return 'es_ES';
      case 'fr':
        return 'fr_FR';
      case 'de':
        return 'de_DE';
      case 'hi':
        return 'hi_IN';
      case 'te':
        return 'te_IN';
      case 'ta':
        return 'ta_IN';
      case 'ar':
        return 'ar_SA';
      case 'zh':
        return 'zh_CN';
      case 'ja':
        return 'ja_JP';
      case 'pt':
        return 'pt_BR';
      case 'it':
        return 'it_IT';
      case 'ru':
        return 'ru_RU';
      default:
        return 'en_US';
    }
  }

  Future<bool> startListening({
    required String languageCode,
    required Function(String recognizedText) onResult,
    required Function() onListeningComplete,
    required Function(String error) onError,
  }) async {
    final available = await init(
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          onListeningComplete();
        }
      },
    );

    if (!available) {
      onError('Speech recognition is not available or permission denied.');
      return false;
    }

    try {
      final localeId = _getSttLocaleId(languageCode);
      await _speech.listen(
        onResult: (result) {
          if (result.recognizedWords.isNotEmpty) {
            onResult(result.recognizedWords);
          }
        },
        listenOptions: stt.SpeechListenOptions(
          localeId: localeId,
          listenFor: const Duration(seconds: 60),
          pauseFor: const Duration(seconds: 4), // Auto-stop after 4 seconds of silence!
          cancelOnError: false,
          partialResults: true,
          listenMode: stt.ListenMode.dictation,
        ),
      );
      return true;
    } catch (e) {
      onError('Listening failed: $e');
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await _speech.stop();
    } catch (_) {}
  }

  Future<void> cancel() async {
    try {
      await _speech.cancel();
    } catch (_) {}
  }
}
