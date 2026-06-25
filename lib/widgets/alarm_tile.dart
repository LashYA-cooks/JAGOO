import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/alarm_model.dart';
import '../providers/alarm_provider.dart';

class AlarmTile extends StatelessWidget {
  final AlarmModel alarm;
  const AlarmTile({super.key, required this.alarm});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: alarm.isActive
                ? const Color(0xFF6C63FF).withOpacity(0.5)
                : Colors.white12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(alarm.timeFormatted,
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: alarm.isActive ? Colors.white : Colors.white38)),
              const SizedBox(height: 4),
              Text(
                  alarm.days.isEmpty ? 'Once' : alarm.days.join(', '),
                  style: const TextStyle(color: Colors.white54, fontSize: 13)),
              Text('♫ ${alarm.music}',
                  style: const TextStyle(color: Colors.white38, fontSize: 12)),
            ]),
          ),
          Switch(
            value: alarm.isActive,
            activeColor: const Color(0xFF6C63FF),
            onChanged: (_) =>
                context.read<AlarmProvider>().toggleAlarm(alarm.id),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () =>
                context.read<AlarmProvider>().deleteAlarm(alarm.id),
          ),
        ],
      ),
    );
  }
}