class AlarmModel {
  final String id;
  final String time;       // "07:30"
  final List<String> days; // ["Mon", "Wed", "Fri"]
  final String music;
  final String quote;
  bool isActive;

  AlarmModel({
    required this.id,
    required this.time,
    required this.days,
    required this.music,
    required this.quote,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'time': time,
    'days': days,
    'music': music,
    'quote': quote,
    'isActive': isActive,
  };

  factory AlarmModel.fromMap(Map<String, dynamic> map) => AlarmModel(
    id: map['id'],
    time: map['time'],
    days: List<String>.from(map['days']),
    music: map['music'],
    quote: map['quote'],
    isActive: map['isActive'] ?? true,
  );
}