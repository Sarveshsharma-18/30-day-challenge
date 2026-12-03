import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getCachedProducts();

  Future<List<Product>> syncProducts();
}
