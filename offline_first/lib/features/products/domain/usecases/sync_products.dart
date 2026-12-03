import '../entities/product.dart';
import '../repositories/product_repository.dart';

class SyncProducts {
  final ProductRepository repository;

  SyncProducts(this.repository);

  Future<List<Product>> call() {
    return repository.syncProducts();
  }
}
