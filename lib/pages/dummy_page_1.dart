import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/app_bar_with_recording.dart';

class DummyPage1 extends StatefulWidget {
  const DummyPage1({super.key});

  @override
  State<DummyPage1> createState() => _DummyPage1State();
}

class _DummyPage1State extends State<DummyPage1> {
  int _counter = 0;
  bool _toggle = false;
  double _sliderValue = 50.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithRecording(
        title: 'Dummy Page 1',
        recordingService: recordingService,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.dashboard, size: 64, color: Colors.blue),
            const SizedBox(height: 24),
            const Text(
              'This is Dummy Page 1',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),

            // Counter button
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Counter: $_counter',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _counter++;
                        });
                      },
                      child: const Text('Increment Counter'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Toggle button
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Toggle Switch:',
                      style: TextStyle(fontSize: 16),
                    ),
                    Switch(
                      value: _toggle,
                      onChanged: (value) {
                        setState(() {
                          _toggle = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Slider
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Slider Value: ${_sliderValue.toInt()}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Slider(
                      value: _sliderValue,
                      min: 0,
                      max: 100,
                      divisions: 100,
                      label: _sliderValue.toInt().toString(),
                      onChanged: (double value) {
                        setState(() {
                          _sliderValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
