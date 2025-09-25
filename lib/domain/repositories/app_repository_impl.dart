import 'package:machine_test_ociuz/data/remote/datasource/app_datasource.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/data/repository/app_repository.dart';

class AppRepositoryImpl extends AppRepository {
  final AppDatasource appDatasource;

  AppRepositoryImpl(this.appDatasource);

  @override
  Future<List<ProductResponseModal>> allProducts() {
    return appDatasource.allProducts();
  }

}
