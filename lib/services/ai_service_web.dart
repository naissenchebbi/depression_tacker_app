import 'package:flutter/foundation.dart';

/// `tflite_flutter` ne s’exécute pas sur le web (FFI). Prévois un autre moteur
/// (p. ex. TensorFlow.js) si tu as besoin d’inférence côté navigateur.
class AIService {
  static bool _isInitialized = false;
  static bool get isReady => false;

  static Future<void> init() async {
    if (_isInitialized) return;
    _isInitialized = true;
    if (kDebugMode) {
      debugPrint(
        'AIService: TFLite (tflite_flutter) n’est pas disponible sur le web.',
      );
    }
  }

  static Future<double> predict(List<double> features) async => 0.0;
}
