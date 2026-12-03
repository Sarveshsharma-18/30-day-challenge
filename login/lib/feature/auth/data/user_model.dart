import 'package:login/feature/auth/domain/user.dart';

class UserModel extends User {
  UserModel({required super.id, required super.username, required super.token});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      token: json['token'] ?? '',
    );
  }
}
