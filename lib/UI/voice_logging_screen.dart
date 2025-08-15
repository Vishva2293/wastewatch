import 'package:flutter/material.dart';
import '../Utils/firestore_service.dart';
import '../Utils/voice_service.dart';
import '../custom/custom_dialog.dart';

class VoiceLoggingScreen extends StatefulWidget {
  const VoiceLoggingScreen({super.key});

  @override
  State<VoiceLoggingScreen> createState() => _VoiceLoggingScreenState();
}

class _VoiceLoggingScreenState extends State<VoiceLoggingScreen> {
  /* final VoiceService _voiceService = VoiceService();
  final FirestoreService _firestoreService = FirestoreService();*/
  String _text = '';

  /* Future<void> _startListening() async {
    final available = await _voiceService.initSpeech();
    if(!available){
      CustomDialog.show(context, title: 'Error', message: 'Speech not available');
      return;
    }
    final result = await _voiceService.listen();
    setState(() => _text = result);
    await _firestoreService.logWaste('user123', {'voice_log': result, 'timestamp': DateTime.now()});
    CustomDialog.show(context, title: 'Logged', message: 'You said: $result');
  }*/

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.mic, size: 100, color: Colors.grey),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {  },
            child: const Text('Log Voice Waste'),
          ),
          if (_text.isNotEmpty)
            Text('Last log: $_text', style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
