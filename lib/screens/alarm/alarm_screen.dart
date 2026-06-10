import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jago/providers/alarm_provider.dart';
import 'package:jago/models/alarm_model.dart';
import 'package:jago/widgets/alarm_tile.dart';

const _musicOptions = ['Rooster Crow', 'Gentle Bells', 'Morning Birds', 'Lo-Fi Beat', 'Beep Classic'];
const _quoteOptions = [
  '"Rise and shine — the world is yours."',
  '"Every morning is a fresh start."',
  '"You are stronger than you think."',
  '"Dream it. Wake up. Do it."',
  '"Today is your day!"',
];
const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

class AlarmScreen extends StatelessWidget {
  const AlarmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alarms = context.watch<AlarmProvider>().alarms;
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Alarms', style: TextStyle(color: Colors.white)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add),
        onPressed: () => _showAddAlarmSheet(context),
      ),
      body: alarms.isEmpty
          ? const Center(
          child: Text('No alarms yet.\nTap + to add one.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 16)))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alarms.length,
        itemBuilder: (_, i) => AlarmTile(alarm: alarms[i]),
      ),
    );
  }

  void _showAddAlarmSheet(BuildContext context) {
    TimeOfDay selectedTime = TimeOfDay.now();
    List<String> selectedDays = [];
    String selectedMusic = _musicOptions.first;
    String selectedQuote = _quoteOptions.first;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Padding(
          padding: EdgeInsets.fromLTRB(
              24, 24, 24, MediaQuery.of(ctx).viewInsets.bottom + 24),
          child: SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('New Alarm',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              // Time picker
              Center(
                child: GestureDetector(
                  onTap: () async {
                    final t = await showTimePicker(
                        context: ctx, initialTime: selectedTime);
                    if (t != null) setLocal(() => selectedTime = t);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(selectedTime.format(ctx),
                        style: const TextStyle(
                            color: Color(0xFF6C63FF),
                            fontSize: 40,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Day selector
              const Text('Repeat', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _days.map((d) {
                  final sel = selectedDays.contains(d);
                  return ChoiceChip(
                    label: Text(d),
                    selected: sel,
                    onSelected: (v) => setLocal(() =>
                    v ? selectedDays.add(d) : selectedDays.remove(d)),
                    selectedColor: const Color(0xFF6C63FF),
                    labelStyle: TextStyle(
                        color: sel ? Colors.white : Colors.white54),
                    backgroundColor: Colors.white12,
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              // Music picker
              const Text('Wake-up Music', style: TextStyle(color: Colors.white70)),
              DropdownButton<String>(
                value: selectedMusic,
                dropdownColor: const Color(0xFF1A1A2E),
                style: const TextStyle(color: Colors.white),
                isExpanded: true,
                items: _musicOptions
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (v) => setLocal(() => selectedMusic = v!),
              ),
              const SizedBox(height: 12),
              // Quote picker
              const Text('Morning Quote', style: TextStyle(color: Colors.white70)),
              DropdownButton<String>(
                value: selectedQuote,
                dropdownColor: const Color(0xFF1A1A2E),
                style: const TextStyle(color: Colors.white, fontSize: 13),
                isExpanded: true,
                items: _quoteOptions
                    .map((q) => DropdownMenuItem(value: q, child: Text(q)))
                    .toList(),
                onChanged: (v) => setLocal(() => selectedQuote = v!),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    final alarm = AlarmModel(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      time: selectedTime.format(ctx),
                      days: selectedDays,
                      music: selectedMusic,
                      quote: selectedQuote,
                    );
                    context.read<AlarmProvider>().addAlarm(alarm);
                    Navigator.pop(ctx);
                  },
                  child: const Text('SET ALARM',
                      style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}