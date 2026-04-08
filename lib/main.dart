import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voz a Texto',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
      home: const VoiceToTextPage(),
    );
  }
}

class VoiceToTextPage extends StatefulWidget {
  const VoiceToTextPage({super.key});

  @override
  State<VoiceToTextPage> createState() => _VoiceToTextPageState();
}

class _VoiceToTextPageState extends State<VoiceToTextPage> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = "Presiona el micrófono y empieza a hablar";
  final String espIp = "http://192.168.31.35";

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  Future<void> _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (status) {
          debugPrint("STATUS: $status");
        },
        onError: (error) {
          debugPrint("ERROR: $error");
        },
      );

      if (available) {
        setState(() => _isListening = true);

        _speech.listen(
          localeId: "es-MX",
          onResult: (result) {
            setState(() {
              _text = result.recognizedWords.isNotEmpty
                  ? result.recognizedWords
                  : "No se reconoció texto";
            });
          },
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No se pudo acceder al reconocimiento de voz"),
          ),
        );
      }
    } else {
      setState(() => _isListening = false);
      await _speech.stop();

      if (_text.trim().isNotEmpty &&
          _text != "Presiona el micrófono y empieza a hablar") {
        _sendToESP(_text);
      }
    }
  }

  Future<void> _sendToESP(String msg) async {
    try {
      final uri = Uri.parse("$espIp/set?msg=${Uri.encodeComponent(msg)}");
      await http.get(uri);

      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Texto enviado: $msg")));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Error enviando el texto")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF38BDF8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.record_voice_over_rounded,
                  size: 80,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Transcriptor de Voz",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isListening ? "Escuchando..." : "Presiona para hablar",
                  style: TextStyle(
                    fontSize: 16,
                    color: _isListening ? Colors.amberAccent : Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Texto reconocido",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          height: 1.4,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                GestureDetector(
                  onTap: _listen,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: _isListening ? 95 : 85,
                    height: _isListening ? 95 : 85,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _isListening ? Colors.redAccent : Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: (_isListening ? Colors.red : Colors.black26),
                          blurRadius: 20,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isListening ? Icons.mic : Icons.mic_none_rounded,
                      size: 42,
                      color: _isListening ? Colors.white : Colors.blueAccent,
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Text(
                  _isListening
                      ? "Toca para detener y enviar"
                      : "Toca para empezar",
                  style: const TextStyle(fontSize: 15, color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
