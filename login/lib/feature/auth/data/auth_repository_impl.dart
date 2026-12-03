import 'package:login/core/api_client.dart';
import 'package:login/feature/auth/data/user_model.dart';
import 'package:login/feature/auth/domain/auth_repository.dart';
import 'package:login/feature/auth/domain/user.dart';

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
