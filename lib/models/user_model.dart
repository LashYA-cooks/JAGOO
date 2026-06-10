class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoUrl,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) => UserModel(
    uid: uid,
    email: map['email'] ?? '',
    displayName: map['displayName'] ?? 'JAGOO User',
    photoUrl: map['photoUrl'],
  );

  Map<String, dynamic> toMap() => {
    'email': email,
    'displayName': displayName,
    'photoUrl': photoUrl,
  };
}