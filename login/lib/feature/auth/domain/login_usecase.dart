import 'package:login/feature/auth/domain/auth_repository.dart';
import 'package:login/feature/auth/domain/user.dart';

class LoginUsecase {
  final AuthRepository repositry;
  LoginUsecase(this.repositry);

  Future<User> call(String username, String password) {
    return repositry.login(username, password);
  }
}
