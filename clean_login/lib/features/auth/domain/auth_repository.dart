// import 'package:clean_login/features/auth/domain/user.dart';

// abstract class AuthRepository {
//   Future<User> login(String username, String password);
// }

import 'package:clean_login/features/auth/domain/user.dart';

abstract class AuthRepository {
  Future<User> login(String username, String password);
}
