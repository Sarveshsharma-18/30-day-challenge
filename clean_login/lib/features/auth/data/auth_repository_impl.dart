// import 'package:clean_login/features/auth/domain/auth_repository.dart';
// import 'package:clean_login/features/auth/domain/user.dart';

// import '../../../core/api_client.dart';

// import 'user_model.dart';

// class AuthRepositoryImpl implements AuthRepository {
//   final ApiClient apiClient;

//   AuthRepositoryImpl(this.apiClient);

//   @override
//   Future<User> login(String username, String password) async {
//     // Call login API
//     final response = await apiClient.post('/auth/login', {
//       'username': username,
//       'password': password,
//     });

//     // Convert API response into UserModel
//     return UserModel.fromJson(response);
//   }
// }

import 'package:clean_login/core/api_client.dart';
import 'package:clean_login/features/auth/data/user_model.dart';
import 'package:clean_login/features/auth/domain/auth_repository.dart';
import 'package:clean_login/features/auth/domain/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient apiClient;
  AuthRepositoryImpl(this.apiClient);
  @override
  Future<User> login(String username, String password) async {
    final response = await apiClient.post('/auth/login', {
      'username': username,
      'password': password,
    });
    return UserModel.fromJson(response);
  }
}
