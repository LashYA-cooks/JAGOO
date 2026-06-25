import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/alarm_model.dart';
import '../services/alarm_service.dart';

class AlarmProvider extends ChangeNotifier {
  List<AlarmModel> _alarms = [];
  bool _isInitialized = false;

  List<AlarmModel> get alarms => List.unmodifiable(_alarms);

  AlarmProvider() {
    _loadAlarms();
  }

  Future<void> _loadAlarms() async {
    if (_isInitialized) return;
    
    debugPrint('JAGOO: Loading alarms...');
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString('jagoo_alarms');
      if (data != null) {
        final List decoded = json.decode(data);
        _alarms = decoded.map((m) => AlarmModel.fromMap(m)).toList();
        debugPrint('JAGOO: Loaded ${_alarms.length} alarms.');
      }
    } catch (e) {
      debugPrint('JAGOO: Error loading: $e');
    }
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> _saveAlarms() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = json.encode(_alarms.map((a) => a.toMap()).toList());
      await prefs.setString('jagoo_alarms', data);
      debugPrint('JAGOO: Saved ${_alarms.length} alarms.');
    } catch (e) {
      debugPrint('JAGOO: Save error: $e');
    }
  }

  Future<void> addAlarm(AlarmModel alarm) async {
    debugPrint('JAGOO: Adding alarm ${alarm.id}');
    // Update the list reference to be safe
    _alarms = [..._alarms, alarm];
    notifyListeners();
    
    try {
      await _saveAlarms();
      await AlarmService.scheduleAlarm(alarm);
    } catch (e) {
      debugPrint('JAGOO: Schedule error: $e');
    }
  }

  Future<void> toggleAlarm(String id) async {
    final index = _alarms.indexWhere((a) => a.id == id);
    if (index != -1) {
      final updatedAlarm = _alarms[index];
      updatedAlarm.isActive = !updatedAlarm.isActive;
      
      // Update the list with the modified alarm
      _alarms = List.from(_alarms);
      _alarms[index] = updatedAlarm;
      
      if (updatedAlarm.isActive) {
        await AlarmService.scheduleAlarm(updatedAlarm);
      } else {
        await AlarmService.cancelAlarm(id);
      }
      await _saveAlarms();
      notifyListeners();
    }
  }

  Future<void> deleteAlarm(String id) async {
    await AlarmService.cancelAlarm(id);
    _alarms = _alarms.where((a) => a.id != id).toList();
    await _saveAlarms();
    notifyListeners();
  }
}
