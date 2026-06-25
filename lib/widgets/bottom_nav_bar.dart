import 'package:flutter/material.dart';

class JagooBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const JagooBottomNav(
      {super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const items = [
      BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'Alarm'),
      BottomNavigationBarItem(icon: Icon(Icons.language), label: 'World'),
      BottomNavigationBarItem(icon: Icon(Icons.timer), label: 'Stopwatch'),
      BottomNavigationBarItem(icon: Icon(Icons.bedtime), label: 'Sleep'),
      BottomNavigationBarItem(icon: Icon(Icons.auto_stories), label: 'Story'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
    ];

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: const Color(0xFF12121F),
      selectedItemColor: const Color(0xFF6C63FF),
      unselectedItemColor: Colors.white38,
      type: BottomNavigationBarType.fixed,
      items: items,
      selectedFontSize: 10,
      unselectedFontSize: 10,
      iconSize: 22,
    );
  }
}
