/// Audio playback and recording service for lessons and challenges.
abstract class AudioService {
  Future<void> initialize();
  Future<void> playAsset(String assetPath);
  Future<void> playUrl(String url);
  Future<void> stop();
  Future<void> startRecording();
  Future<String?> stopRecording();
  Future<double> analyzePitch();
  void dispose();
}

/// Audio service placeholder implementation.
class AudioServiceImpl implements AudioService {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> playAsset(String assetPath) async {}

  @override
  Future<void> playUrl(String url) async {}

  @override
  Future<void> stop() async {}

  @override
  Future<void> startRecording() async {}

  @override
  Future<String?> stopRecording() async => null;

  @override
  Future<double> analyzePitch() async => 0.0;

  @override
  void dispose() {}
}
