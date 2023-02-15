
class UserModel {
  final String uid;
  final String name;
  final String email;
  final String dateOfBirth;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.dateOfBirth,
  });

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? dateOfBirth,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uid': uid,
      'name': name,
      'email': email,
      'dateOfBirth': dateOfBirth,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      dateOfBirth: map['dateOfBirth'] as String,
    );
  }

  @override
  String toString() {
    return 'UserModel(uid: $uid, name: $name, email: $email, dateOfBirth: $dateOfBirth)';
  }




}
