import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';

abstract class AppRepository {
  Future<List<ProductResponseModal>> allProducts();
 
}
