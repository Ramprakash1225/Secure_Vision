import 'dart:io' if (dart.library.html) 'package:secure_vision/io_stub.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:secure_vision/utils/logger.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class VoiceRecorderService {
  final AudioRecorder _audioRecorder = AudioRecorder();
  String? _currentRecordingPath;
  bool _isRecording = false;

  bool get isRecording => _isRecording;
  String? get currentRecordingPath => _currentRecordingPath;

  Future<bool> requestPermission() async {
    try {
      final status = await Permission.microphone.request();
      if (status.isGranted) {
        AppLogger.info('Microphone permission granted');
        return true;
      } else {
        AppLogger.warning('Microphone permission denied');
        return false;
      }
    } catch (e) {
      AppLogger.error('Error requesting microphone permission', e);
      return false;
    }
  }

  Future<bool> startRecording() async {
    try {
      if (!await requestPermission()) {
        return false;
      }

      if (await _audioRecorder.hasPermission()) {
        final directory = await getApplicationDocumentsDirectory();
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        _currentRecordingPath = '${directory.path}/recording_$timestamp.m4a';

        await _audioRecorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
          ),
          path: _currentRecordingPath!,
        );

        _isRecording = true;
        AppLogger.info('Recording started: $_currentRecordingPath');
        return true;
      }
      return false;
    } catch (e) {
      AppLogger.error('Error starting recording', e);
      _isRecording = false;
      return false;
    }
  }

  Future<String?> stopRecording() async {
    try {
      if (!_isRecording) {
        return null;
      }

      final path = await _audioRecorder.stop();
      _isRecording = false;
      AppLogger.info('Recording stopped: $path');
      return path;
    } catch (e) {
      AppLogger.error('Error stopping recording', e);
      _isRecording = false;
      return null;
    }
  }

  Future<void> cancelRecording() async {
    try {
      if (_isRecording) {
        await _audioRecorder.stop();
        if (!kIsWeb && _currentRecordingPath != null) {
          final file = File(_currentRecordingPath!);
          if (await file.exists()) {
            await file.delete();
          }
        }
        _isRecording = false;
        _currentRecordingPath = null;
        AppLogger.info('Recording cancelled');
      }
    } catch (e) {
      AppLogger.error('Error cancelling recording', e);
    }
  }

  Future<void> dispose() async {
    try {
      if (_isRecording) {
        await _audioRecorder.stop();
      }
      await _audioRecorder.dispose();
    } catch (e) {
      AppLogger.error('Error disposing recorder', e);
    }
  }
}

