import 'package:rhythmquest/services/audio/audio_service.dart';

/// Manages audio session lifecycle across features.
class AudioPlayerManager {
  AudioPlayerManager(this._audioService);

  final AudioService _audioService;

  bool _isSessionActive = false;

  Future<void> beginSession() async {
    if (!_isSessionActive) {
      await _audioService.initialize();
      _isSessionActive = true;
    }
  }

  Future<void> endSession() async {
    await _audioService.stop();
    _isSessionActive = false;
  }
}
