/*
import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceService {
  final stt.SpeechToText _speech = stt.SpeechToText();

  Future<bool> initSpeech() async {
    return await _speech.initialize();
  }

  Future<String> listen() async {
    String resultText = '';
    await _speech.listen(onResult: (val) {
      resultText = val.recognizedWords;
    });
    return resultText;
  }

  void stop() {
    _speech.stop();
  }
}*/
