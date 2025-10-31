import 'package:flutter/material.dart';
import '../services/recording_service.dart';

class RecordingModal extends StatelessWidget {
  final RecordingService recordingService;

  const RecordingModal({super.key, required this.recordingService});

  Future<void> _startRecording(BuildContext context, bool withAudio) async {
    final started = await recordingService.startRecording(withAudio: withAudio);
    if (context.mounted) {
      Navigator.of(context).pop();
      if (started) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              withAudio
                  ? 'Recording started with audio'
                  : 'Recording started without audio',
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to start recording'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.videocam, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Start Screen Recording',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              'Choose recording option:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _startRecording(context, true),
                icon: const Icon(Icons.mic),
                label: const Text('With Audio (Default)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _startRecording(context, false),
                icon: const Icon(Icons.videocam),
                label: const Text('Without Audio'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }
}
