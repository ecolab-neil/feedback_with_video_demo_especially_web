import 'package:flutter/material.dart';
import 'package:flutter_screen_recording/flutter_screen_recording.dart';

class RecordingService extends ChangeNotifier {
  bool _isRecording = false;
  bool _hasAudio = false;
  String? _recordingPath;

  bool get isRecording => _isRecording;
  bool get hasAudio => _hasAudio;
  String? get recordingPath => _recordingPath;

  Future<bool> startRecording({bool withAudio = true}) async {
    if (_isRecording) {
      return false;
    }

    try {
      bool started = false;

      if (withAudio) {
        started = await FlutterScreenRecording.startRecordScreenAndAudio(
          'recording_with_audio_${DateTime.now().millisecondsSinceEpoch}',
        );
      } else {
        started = await FlutterScreenRecording.startRecordScreen(
          'recording_without_audio_${DateTime.now().millisecondsSinceEpoch}',
        );
      }

      if (started) {
        _isRecording = true;
        _hasAudio = withAudio;
        _recordingPath = null;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error starting recording: $e');
      return false;
    }
  }

  Future<String?> stopRecording() async {
    if (!_isRecording) {
      return null;
    }

    try {
      String path = await FlutterScreenRecording.stopRecordScreen;
      _isRecording = false;
      _hasAudio = false;
      _recordingPath = path;
      notifyListeners();
      return path;
    } catch (e) {
      debugPrint('Error stopping recording: $e');
      _isRecording = false;
      _hasAudio = false;
      notifyListeners();
      return null;
    }
  }
}
