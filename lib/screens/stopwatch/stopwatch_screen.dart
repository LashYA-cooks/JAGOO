import 'dart:async';
import 'package:flutter/material.dart';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});
  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  final Stopwatch _sw = Stopwatch();
  late Timer _timer;
  final List<String> _laps = [];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 30), (_) {
      if (_sw.isRunning) {
        if (mounted) setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _format(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = (d.inMinutes % 60).toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    final ms = ((d.inMilliseconds % 1000) ~/ 10).toString().padLeft(2, '0');
    return '$h:$m:$s.$ms';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text('Stopwatch', style: TextStyle(color: Colors.white))),
      body: Column(
        children: [
          const SizedBox(height: 40),
          RepaintBoundary(
            child: Text(_format(_sw.elapsed),
                style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFeatures: [FontFeature.tabularFigures()])),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CircleBtn(
                label: _sw.isRunning ? 'PAUSE' : 'START',
                color: _sw.isRunning ? Colors.orange : const Color(0xFF6C63FF),
                onTap: () => setState(
                        () => _sw.isRunning ? _sw.stop() : _sw.start()),
              ),
              const SizedBox(width: 20),
              _CircleBtn(
                label: 'LAP',
                color: Colors.white12,
                onTap: _sw.isRunning
                    ? () => setState(() => _laps.insert(0, _format(_sw.elapsed)))
                    : null,
              ),
              const SizedBox(width: 20),
              _CircleBtn(
                label: 'RESET',
                color: Colors.white12,
                onTap: () => setState(() {
                  _sw.reset();
                  _laps.clear();
                }),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: _laps.length,
              itemBuilder: (_, i) => ListTile(
                leading: Text('Lap ${_laps.length - i}',
                    style: const TextStyle(color: Colors.white54)),
                trailing: Text(_laps[i],
                    style: const TextStyle(
                        color: Colors.white,
                        fontFeatures: [FontFeature.tabularFigures()])),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback? onTap;
  const _CircleBtn({required this.label, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      alignment: Alignment.center,
      child: Text(label,
          style: TextStyle(
              color: onTap != null ? Colors.white : Colors.white24,
              fontWeight: FontWeight.bold,
              fontSize: 12)),
    ),
  );
}