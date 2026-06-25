class AlarmModel {
  final String id;
  final int hour;
  final int minute;
  final List<String> days; // ["Mon", "Wed", "Fri"]
  final String music;
  final String quote;
  bool isActive;

  AlarmModel({
    required this.id,
    required this.hour,
    required this.minute,
    required this.days,
    required this.music,
    required this.quote,
    this.isActive = true,
  });

  String get timeFormatted {
    final h = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final m = minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'hour': hour,
    'minute': minute,
    'days': days,
    'music': music,
    'quote': quote,
    'isActive': isActive,
  };

  factory AlarmModel.fromMap(Map<String, dynamic> map) => AlarmModel(
    id: map['id'],
    hour: map['hour'],
    minute: map['minute'],
    days: List<String>.from(map['days']),
    music: map['music'],
    quote: map['quote'],
    isActive: map['isActive'] ?? true,
  );
}