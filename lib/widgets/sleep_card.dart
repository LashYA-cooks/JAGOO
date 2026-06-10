import 'package:flutter/material.dart';
import '../models/sleep_entry_model.dart';

class SleepCard extends StatelessWidget {
  final SleepEntry entry;
  const SleepCard({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final h = entry.hours.floor();
    final m = ((entry.hours - h) * 60).round();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2D1B69), Color(0xFF11998E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(children: [
        const Text('You slept for', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 8),
        Text('${h}h ${m}m',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 44,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(entry.feedback,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 15)),
      ]),
    );
  }
}