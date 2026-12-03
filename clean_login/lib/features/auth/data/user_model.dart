// import 'package:clean_login/features/auth/domain/user.dart';

// class UserModel extends User {
//    UserModel({
//     required super.id,
//     required super.username,
//     required super.email,
//     required super.accestoken,
//   });

//   // Convert JSON response into UserModel
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'] ?? 0,
//       username: json['username'] ?? '',
//       email: json['email'] ?? '',
//       accestoken: json['accessToken'] ?? '',
//     );
//   }
// }

import 'package:clean_login/features/auth/domain/user.dart';

class UserModel extends User {
  UserModel({
    required super.id,
    required super.username,
    required super.email,
    required super.accestoken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      accestoken: json['accessToken'] ?? '',
    );
  }
}
