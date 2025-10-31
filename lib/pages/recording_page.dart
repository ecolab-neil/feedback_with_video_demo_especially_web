import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/app_bar_with_recording.dart';

class RecordingPage extends StatelessWidget {
  const RecordingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithRecording(
        title: 'Recording Status',
        recordingService: recordingService,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Status indicator
              ListenableBuilder(
                listenable: recordingService,
                builder: (context, child) {
                  final isRecording = recordingService.isRecording;
                  final hasAudio = recordingService.hasAudio;

                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isRecording
                          ? Colors.red.withValues(alpha: 0.1)
                          : Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          isRecording
                              ? Icons.fiber_manual_record
                              : Icons.circle_outlined,
                          size: 64,
                          color: isRecording ? Colors.red : Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          isRecording
                              ? (hasAudio
                                    ? 'Recording with audio...'
                                    : 'Recording without audio...')
                              : 'Not recording',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isRecording ? Colors.red : Colors.grey[700],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (isRecording && hasAudio)
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              'Audio: ON',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // Instructions
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Instructions:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• Use the record button in the app bar to start recording',
                      style: TextStyle(fontSize: 14),
                    ),
                    Text(
                      '• Recording continues while navigating between pages',
                      style: TextStyle(fontSize: 14),
                    ),
                    Text(
                      '• Default recording includes audio',
                      style: TextStyle(fontSize: 14),
                    ),
                    Text(
                      '• Click "Stop Recording" in the app bar when done',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
