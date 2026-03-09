import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Service responsible for converting text into vector embeddings.
/// Currently uses a deterministic mock generator, but is wired up with
/// Dio to eventually download a real on-device model (like Gemma or BERT).
class EmbeddingService {
  final Dio _dio;

  // Real medical models use 768 dimensions. We use the same number here
  // so the database schema doesn't have to change when we upgrade to real AI.
  static const int dimensions = 768;

  EmbeddingService(this._dio);

  Future<List<double>> embed(String text) async {
    debugPrint('🧠 [Embedder] Generating 768d vector for text chunk...');

    // For now, we return the deterministic mock vector so we can test the DB logic.
    return _mockEmbed(text);
  }

  /// Downloads the large On-Device Model with progress tracking.
  /// Standard Flutter `http` struggles with massive files. We use Dio because
  /// it natively supports byte-stream tracking to power a UI progress bar.
  Future<void> downloadOnDeviceModel(String url, String savePath) async {
    debugPrint('🌐 [Network] Starting download of on-device AI model...');
    await _dio.download(
      url,
      savePath,
      onReceiveProgress: (received, total) {
        if (total != -1) {
          final percent = (received / total * 100).toStringAsFixed(0);
          debugPrint('📥 [Network] Downloading AI Brain: $percent%');
        }
      },
    );
  }

  /// Generates a "fake" embedding that is deterministic.
  /// "Deterministic" means if you pass the exact same string twice,
  /// it will generate the exact same 768 random numbers both times.
  List<double> _mockEmbed(String text) {
    // 1. THE SEED: Add up the ASCII values of the text characters.
    // "Malaria" will always equal the same sum.
    final seed = text.codeUnits.fold(0, (prev, element) => prev + element);

    // 2. THE GENERATOR: Feed that sum into a Random generator.
    final random = Random(seed);

    // 3. THE RAW MATH: Create 768 random decimals.
    final raw = List.generate(dimensions, (_) => random.nextDouble());

    // 4. NORMALIZATION: Calculate the magnitude (length) of the vector.
    final magnitude = sqrt(raw.map((e) => e * e).reduce((a, b) => a + b));

    // 5. THE OUTPUT: Divide every number by the magnitude so the total length equals 1.
    return raw.map((e) => e / magnitude).toList();
  }
}
