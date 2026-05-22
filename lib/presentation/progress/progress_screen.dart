import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  static const String name = 'progress';
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress Indicator')),
      body: _ProgressView(),
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 30),
          const Text('Circular Progress Indicator'),
          const SizedBox(height: 10),
          const CircularProgressIndicator(
            strokeWidth: 2,
            backgroundColor: Colors.black45,
          ),
          const SizedBox(height: 30),
          const Text('Linear Progress Indicator'),
          StreamBuilder(
            stream: Stream.periodic(const Duration(milliseconds: 300), (value) {
              return (value * 2) / 100;
            }).takeWhile((value) => value < 100),
            builder: (context, snapshot) {
              final progressValue = snapshot.data ?? 0;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    CircularProgressIndicator(
                      value: progressValue,
                      strokeWidth: 2,
                      backgroundColor: Colors.black45,
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progressValue,
                        backgroundColor: Colors.black45,
                      ),
                    ),
                    Text('${(progressValue * 100).toInt()}%'),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
