/*
import 'dart:io';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class AIService {
  Interpreter? _interpreter;

  Future<void> loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/waste_model.tflite');
      print("Model loaded from local assets.");
    } catch (e) {
      print("Error loading local asset model: $e");
    }
  }

  List<List<List<double>>> _preprocessImage(File imageFile, int inputSize) {
    final bytes = imageFile.readAsBytesSync();
    img.Image image = img.decodeImage(bytes)!;
    img.Image resized = img.copyResize(image, width: inputSize, height: inputSize);

    List<List<List<double>>> input = List.generate(
      inputSize,
          (y) => List.generate(
        inputSize,
            (x) => [
          ((resized.getPixel(x, y) & 0xFF) / 255.0),          // R
          (((resized.getPixel(x, y) >> 8) & 0xFF) / 255.0),   // G
          (((resized.getPixel(x, y) >> 16) & 0xFF) / 255.0),  // B
        ],
      ),
    );

    return input;
  }

  Future<String> classifyWaste(File imageFile) async {
    if (_interpreter == null) await loadModel();

    if (_interpreter == null) return "Unknown";

    const int inputSize = 224; // adjust according to your model
    var input = _preprocessImage(imageFile, inputSize);

    var output = List.filled(4, 0.0).reshape([1, 4]); // 4 classes
    _interpreter!.run([input], output);

    int maxIndex = 0;
    double maxScore = output[0][0];
    for (int i = 1; i < output[0].length; i++) {
      if (output[0][i] > maxScore) {
        maxScore = output[0][i];
        maxIndex = i;
      }
    }

    final categories = ["Recyclable", "Organic", "E-Waste", "Landfill"];
    return categories[maxIndex];
  }
}
*/
