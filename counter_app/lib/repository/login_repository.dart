import 'package:counter_app/datasource/login_datasource.dart';

class LoginRepository {
  final LoginDatasource sourc;
  LoginRepository(this.sourc);

  Future<bool> requestLogin(String username, String password) {
    return sourc.requestLogin(username, password);
  }
}
