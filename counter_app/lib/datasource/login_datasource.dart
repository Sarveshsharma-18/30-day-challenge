import 'package:dio/dio.dart';

class LoginDatasource {
  Dio dio = Dio();

  Future<bool> requestLogin(String username, String password) async {
    try {
      Response response = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {'username': username, 'password': password},
        queryParameters: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        return Future.value(true);
      } else {
        return Future.error(false);
      }
    } catch (e) {
      return Future.error(e.toString());
    }
  }
}
