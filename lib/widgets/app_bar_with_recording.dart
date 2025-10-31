import 'package:flutter/material.dart';
import '../services/recording_service.dart';
import '../widgets/recording_modal.dart';

class AppBarWithRecording extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final RecordingService recordingService;

  const AppBarWithRecording({
    super.key,
    required this.title,
    required this.recordingService,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  void _showRecordingModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => RecordingModal(recordingService: recordingService),
    );
  }

  Future<void> _stopRecording(BuildContext context) async {
    final path = await recordingService.stopRecording();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            path != null ? 'Recording saved to: $path' : 'Recording stopped',
          ),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: recordingService,
      builder: (context, child) {
        return AppBar(
          title: Row(
            children: [
              Expanded(child: Text(title)),
              if (recordingService.isRecording) ...[
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'REC',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          actions: [
            if (recordingService.isRecording)
              IconButton(
                icon: const Icon(Icons.stop),
                tooltip: 'Stop Recording',
                color: Colors.red,
                onPressed: () => _stopRecording(context),
              )
            else
              IconButton(
                icon: const Icon(Icons.videocam),
                tooltip: 'Start Recording',
                onPressed: () => _showRecordingModal(context),
              ),
          ],
        );
      },
    );
  }
}
