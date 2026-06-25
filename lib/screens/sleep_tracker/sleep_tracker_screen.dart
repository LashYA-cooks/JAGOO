import 'package:flutter/material.dart';
import '../../models/sleep_entry_model.dart';
import '../../widgets/sleep_card.dart';

class SleepTrackerScreen extends StatefulWidget {
  const SleepTrackerScreen({super.key});
  @override
  State<SleepTrackerScreen> createState() => _SleepTrackerScreenState();
}

class _SleepTrackerScreenState extends State<SleepTrackerScreen> {
  DateTime? _bedTime;
  DateTime? _wakeTime;
  SleepEntry? _lastEntry;

  Future<void> _pickTime(bool isBed) async {
    final now = DateTime.now();
    final t = await showTimePicker(
        context: context, initialTime: TimeOfDay.fromDateTime(now));
    if (t == null) return;
    final dt = DateTime(now.year, now.month, now.day, t.hour, t.minute);
    setState(() => isBed ? _bedTime = dt : _wakeTime = dt);
  }

  void _calculate() {
    if (_bedTime == null || _wakeTime == null) return;
    var wake = _wakeTime!;
    if (wake.isBefore(_bedTime!)) wake = wake.add(const Duration(days: 1));
    setState(() => _lastEntry = SleepEntry(bedTime: _bedTime!, wakeTime: wake));
  }

  String _fmt(DateTime? dt) {
    if (dt == null) return '--:--';
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Track My Sleep', style: TextStyle(color: Colors.white))),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Row(children: [
              Expanded(child: _TimePickerCard('Bedtime', _fmt(_bedTime), Icons.bedtime,
                      () => _pickTime(true))),
              const SizedBox(width: 16),
              Expanded(child: _TimePickerCard('Wake up', _fmt(_wakeTime), Icons.wb_sunny,
                      () => _pickTime(false))),
            ]),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14))),
                onPressed: _calculate,
                child: const Text('CALCULATE SLEEP',
                    style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              ),
            ),
            if (_lastEntry != null) ...[
              const SizedBox(height: 24),
              SleepCard(entry: _lastEntry!),
            ],
          ]),
        ),
      ),
    );
  }
}

class _TimePickerCard extends StatelessWidget {
  final String label, time;
  final IconData icon;
  final VoidCallback onTap;
  const _TimePickerCard(this.label, this.time, this.icon, this.onTap);

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10)),
      child: Column(children: [
        Icon(icon, color: const Color(0xFF6C63FF), size: 28),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(color: Colors.white54, fontSize: 13)),
        const SizedBox(height: 4),
        Text(time,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold)),
      ]),
    ),
  );
}