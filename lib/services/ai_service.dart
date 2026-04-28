// TFLite : `ai_service_io` (FFI) sauf sur le web → `ai_service_web` (stub).
export 'ai_service_io.dart' if (dart.library.html) 'ai_service_web.dart';
