import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class RecognizerScreen extends StatefulWidget {
  final File? file; // Mobile
  final Uint8List? bytes; // Web

  const RecognizerScreen({super.key, this.file, this.bytes});

  @override
  State<RecognizerScreen> createState() => _RecognizerScreenState();
}

class _RecognizerScreenState extends State<RecognizerScreen> {
  late final TextRecognizer _textRecognizer;
  String recognizedText = '';

  @override
  void initState() {
    super.initState();
    _textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

    // OCR only on mobile
    if (!kIsWeb && widget.file != null) {
      _doTextRecognition();
    }
  }

  Future<void> _doTextRecognition() async {
    final inputImage = InputImage.fromFile(widget.file!);
    final result = await _textRecognizer.processImage(inputImage);

    setState(() {
      recognizedText = result.text;
    });

    // Optional: access blocks / lines / elements
    for (TextBlock block in result.blocks) {
      final Rect rect = block.boundingBox;
      final List<Point<int>> cornerPoints = block.cornerPoints;
      final String text = block.text;

      for (TextLine line in block.lines) {
        for (TextElement element in line.elements) {
          debugPrint(element.text);
        }
      }
    }
  }

  @override
  void dispose() {
    _textRecognizer.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recognizer Screen")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Image preview
            kIsWeb
                ? (widget.bytes != null
                      ? Image.memory(widget.bytes!)
                      : const Text("No image"))
                : (widget.file != null
                      ? Image.file(widget.file!)
                      : const Text("No image")),

            const SizedBox(height: 20),

            // OCR result
            if (!kIsWeb)
              Text(
                recognizedText.isEmpty ? "Recognizing text..." : recognizedText,
                style: const TextStyle(fontSize: 16),
              ),

            if (kIsWeb)
              const Text(
                "Text recognition is not supported on Web",
                style: TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
