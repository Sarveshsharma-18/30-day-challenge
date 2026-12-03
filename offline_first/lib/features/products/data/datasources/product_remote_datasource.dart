import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSource(this.client);

  Future<List<ProductModel>> getProducts() async {
    final response = await client.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    if (response.statusCode != 200) {
      throw Exception('API request failed');
    }

    final data = jsonDecode(response.body);

    return (data['products'] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}
