import 'package:machine_test_ociuz/core/usecase.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/data/repository/app_repository.dart';

class ProductsUsecase extends UseCase<List<ProductResponseModal>, NoParams> {
  final AppRepository appRepository;

  ProductsUsecase(this.appRepository);

  @override
  Future<List<ProductResponseModal>> call(NoParams params) {
    return appRepository.allProducts();
  }
}
