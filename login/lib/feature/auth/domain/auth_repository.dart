import 'package:login/feature/auth/domain/user.dart';

abstract class AuthRepository {
  Future<User> login(String username, String password);
}
