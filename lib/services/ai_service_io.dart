import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class AIService {
  static Interpreter? _interpreter;
  static bool _isInitialized = false;

  static bool get isReady => _isInitialized && _interpreter != null;

  static Future<void> init() async {
    if (_isInitialized) return;

    try {
      final modelData = await rootBundle.load('assets/models/depression_model.tflite');
      final bytes = modelData.buffer.asUint8List(
        modelData.offsetInBytes,
        modelData.lengthInBytes,
      );
      _interpreter = Interpreter.fromBuffer(bytes);
      _isInitialized = true;
      if (kDebugMode) {
        debugPrint('AIService: modèle TFLite chargé.');
      }
    } catch (e, st) {
      if (kDebugMode) {
        debugPrint('AIService: échec chargement modèle: $e\n$st');
      }
    }
  }

  static Future<double> predict(List<double> features) async {
    if (!_isInitialized) await init();
    final i = _interpreter;
    if (i == null) {
      if (kDebugMode) {
        debugPrint('AIService: predict indisponible (modèle non chargé).');
      }
      return 0.0;
    }

    final input = <List<double>>[features];
    final output = <List<double>>[List<double>.filled(1, 0.0)];
    i.run(input, output);
    return output[0][0];
  }
}
