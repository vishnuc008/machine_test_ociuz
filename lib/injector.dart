import 'package:get_it/get_it.dart';
import 'package:machine_test_ociuz/core/api_provider.dart';
import 'package:machine_test_ociuz/core/connection_checker.dart';
import 'package:machine_test_ociuz/data/remote/datasource/app_datasource.dart';
import 'package:machine_test_ociuz/data/repository/app_repository.dart';
import 'package:machine_test_ociuz/domain/repositories/app_repository_impl.dart';
import 'package:machine_test_ociuz/domain/usecases/products_usecase.dart';

final sl = GetIt.instance;
Future<void> setUp() async {
  sl.registerLazySingleton<ApiProvider>(() => ApiProvider());
  sl.registerLazySingleton<ConnectionChecker>(
    () => ConnectionCheckerImpl(sl()),
  );
  sl.registerLazySingleton<AppDatasource>(() => AppDatasourceImpl(sl()));
  sl.registerLazySingleton<AppRepository>(() => AppRepositoryImpl(sl()));
  sl.registerLazySingleton<ProductsUsecase>(() => ProductsUsecase(sl()));
}
