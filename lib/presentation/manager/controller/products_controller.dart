import 'package:flutter/material.dart';
import 'package:machine_test_ociuz/core/response_classify.dart';
import 'package:machine_test_ociuz/core/usecase.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/domain/usecases/products_usecase.dart';
import 'package:machine_test_ociuz/presentation/widgets/custom/custom_print.dart';

class ProductsController extends ChangeNotifier {
  final ProductsUsecase productsUsecase;

  //viewallproducts
  ProductsController(this.productsUsecase);
  ResponseClassify<List<ProductResponseModal>> allProductState =
      ResponseClassify<List<ProductResponseModal>>.error("");
  getAllProducts() async {
    allProductState = ResponseClassify.loading();
    notifyListeners();
    try {
      allProductState = ResponseClassify.completed(
        await productsUsecase.call(NoParams()),
      );
      successPrint("products data fetched");
      notifyListeners();
    } catch (e) {
      allProductState = ResponseClassify.error("$e");
      alertPrint("products data fetched failed");
      notifyListeners();
    }
  }
}
