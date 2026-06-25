import 'dart:async';
import 'package:flutter/material.dart';

const _timezones = {
  'New York': -5, 'London': 0, 'Paris': 1, 'Dubai': 4,
  'Mumbai': 5, 'Bangkok': 7, 'Singapore': 8,
  'Tokyo': 9, 'Sydney': 10, 'Los Angeles': -8,
};

class WorldClockScreen extends StatefulWidget {
  const WorldClockScreen({super.key});
  @override
  State<WorldClockScreen> createState() => _WorldClockScreenState();
}

class _WorldClockScreenState extends State<WorldClockScreen> {
  final List<String> _selected = ['Mumbai', 'London', 'New York'];
  late Timer _timer;
  DateTime _now = DateTime.now().toUtc();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() => _now = DateTime.now().toUtc());
      }
    });
  }

  @override
  void dispose() { _timer.cancel(); super.dispose(); }

  String _timeFor(String city) {
    final offset = _timezones[city]!;
    final t = _now.add(Duration(hours: offset));
    return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}:${t.second.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('World Clock', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: _showAddCity)
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _selected.map((city) => _ClockCard(
          city: city,
          time: _timeFor(city),
          onRemove: () => setState(() => _selected.remove(city)),
        )).toList(),
      ),
    );
  }

  void _showAddCity() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => ListView(
        children: _timezones.keys
            .where((c) => !_selected.contains(c))
            .map((c) => ListTile(
          title: Text(c, style: const TextStyle(color: Colors.white)),
          onTap: () {
            setState(() => _selected.add(c));
            Navigator.pop(context);
          },
        ))
            .toList(),
      ),
    );
  }
}

class _ClockCard extends StatelessWidget {
  final String city, time;
  final VoidCallback onRemove;
  const _ClockCard({required this.city, required this.time, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(city,
                style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text(time,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    fontFeatures: [FontFeature.tabularFigures()])),
          ]),
          IconButton(
              icon: const Icon(Icons.remove_circle_outline, color: Colors.white24),
              onPressed: onRemove),
        ],
      ),
    );
  }
}