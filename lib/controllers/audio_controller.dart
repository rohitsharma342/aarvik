import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

enum PlaybackState { stopped, playing, paused, loading, error }

class AudioController extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  PlaybackState _playbackState = PlaybackState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  String? _currentContentId;
  String? _errorMessage;

  PlaybackState get playbackState => _playbackState;
  Duration get duration => _duration;
  Duration get position => _position;
  String? get currentContentId => _currentContentId;
  String? get errorMessage => _errorMessage;
  bool get isPlaying => _playbackState == PlaybackState.playing;

  AudioController() {
    _initializeListeners();
  }

  void _initializeListeners() {
    _audioPlayer.onDurationChanged.listen((d) {
      _duration = d;
      notifyListeners();
    });

    _audioPlayer.onPositionChanged.listen((p) {
      _position = p;
      notifyListeners();
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      _playbackState = PlaybackState.stopped;
      _position = Duration.zero;
      notifyListeners();
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      switch (state) {
        case PlayerState.playing:
          _playbackState = PlaybackState.playing;
          break;
        case PlayerState.paused:
          _playbackState = PlaybackState.paused;
          break;
        case PlayerState.stopped:
          _playbackState = PlaybackState.stopped;
          break;
        case PlayerState.completed:
          _playbackState = PlaybackState.stopped;
          break;
        default:
          break;
      }
      notifyListeners();
    });
  }

  Future<void> play(String url, String contentId) async {
    try {
      _errorMessage = null;
      _playbackState = PlaybackState.loading;
      _currentContentId = contentId;
      notifyListeners();

      await _audioPlayer.stop();
      await _audioPlayer.setSourceUrl(url);
      await _audioPlayer.resume();
    } catch (e) {
      _playbackState = PlaybackState.error;
      _errorMessage = 'Failed to play audio. Please try again.';
      notifyListeners();
    }
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> resume() async {
    await _audioPlayer.resume();
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    _position = Duration.zero;
    _playbackState = PlaybackState.stopped;
    notifyListeners();
  }

  Future<void> replay() async {
    await _audioPlayer.seek(Duration.zero);
    await _audioPlayer.resume();
  }

  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}