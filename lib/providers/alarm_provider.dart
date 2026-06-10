import 'package:flutter/material.dart';
import '../models/alarm_model.dart';
import '../services/alarm_service.dart';

class AlarmProvider extends ChangeNotifier {
  final List<AlarmModel> _alarms = [];

  List<AlarmModel> get alarms => _alarms;

  Future<void> addAlarm(AlarmModel alarm) async {
    _alarms.add(alarm);
    await AlarmService.scheduleAlarm(alarm);
    notifyListeners();
  }

  void toggleAlarm(String id) {
    final index = _alarms.indexWhere((a) => a.id == id);
    if (index != -1) {
      _alarms[index].isActive = !_alarms[index].isActive;
      if (_alarms[index].isActive) {
        AlarmService.scheduleAlarm(_alarms[index]);
      } else {
        AlarmService.cancelAlarm(id);
      }
      notifyListeners();
    }
  }

  Future<void> deleteAlarm(String id) async {
    await AlarmService.cancelAlarm(id);
    _alarms.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}