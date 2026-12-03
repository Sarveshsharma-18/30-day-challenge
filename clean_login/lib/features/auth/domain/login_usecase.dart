// import 'auth_repository.dart';
// import 'user.dart';

// class LoginUseCase {
//   final AuthRepository repository;

//   LoginUseCase(this.repository);

//   Future<User> call(String username, String password) {
//     // Delegate login operation to repository
//     return repository.login(username, password);
//   }
// }

import 'package:clean_login/features/auth/domain/auth_repository.dart';
import 'package:clean_login/features/auth/domain/user.dart';

class LoginUseCase {
  final AuthRepository repositry;
  LoginUseCase(this.repositry);
  Future<User> call(String username, String password) {
    return repositry.login(username, password);
  }
}
