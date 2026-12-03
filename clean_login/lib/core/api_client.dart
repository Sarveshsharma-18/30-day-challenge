import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;
  ApiClient(this.dio);
  static const String baseUrl = 'https://dummyjson.com';
  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await dio.post(endpoint, data: body);
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['message']
          : null;

      throw Exception(message ?? e.message ?? 'Something went wrong');
    }
  }
}
