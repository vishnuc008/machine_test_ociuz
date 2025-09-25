import 'package:machine_test_ociuz/core/api_provider.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/data/remote/remote_routes/app_remote_routes.dart';

abstract class AppDatasource {
  final ApiProvider apiProvider;
  AppDatasource(this.apiProvider);
  Future<List<ProductResponseModal>> allProducts();
 
}

class AppDatasourceImpl extends AppDatasource {
  AppDatasourceImpl(super.apiProvider);

  @override
  Future<List<ProductResponseModal>> allProducts() async {
    final response = await apiProvider.get(AppRemoteRoutes.products);
    if (response is List) {
      return response.map((e) => ProductResponseModal.fromJson(e)).toList();
    } else {
      throw Exception("Invalid format: expected a List");
    }
  }

}
