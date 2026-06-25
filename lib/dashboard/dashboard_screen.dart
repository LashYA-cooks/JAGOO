import 'package:flutter/material.dart';
import '../screens/alarm/alarm_screen.dart';
import '../screens/world_clock/world_clock_screen.dart';
import '../screens/stopwatch/stopwatch_screen.dart';
import '../screens/sleep_tracker/sleep_tracker_screen.dart';
import '../screens/account/account_screen.dart';
import '../screens/bedtime_story/bedtime_story_screen.dart';
import '../widgets/bottom_nav_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const AlarmScreen(),
    const WorldClockScreen(),
    const StopwatchScreen(),
    const SleepTrackerScreen(),
    const BedtimeStoryScreen(),
    const AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: JagooBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}
