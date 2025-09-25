import 'package:flutter/material.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/presentation/widgets/custom/bottom_msg.dart';

class CartController extends ChangeNotifier {
  final List<ProductResponseModal> cartList = [];
  List<ProductResponseModal> get cartItems => cartList;

  void addToCart(ProductResponseModal product, context) {
    if (cartItems.any((element) => element.id == product.id)) {
      showStyledBottomMessage(
        context,
        "Oops",
        "Product is already in the cart",
        isSuccess: false,
      );
    } else {
      cartItems.add(product);
      showStyledBottomMessage(
        context,
        "Success",
        "${product.title} added to cart",
        isSuccess: true,
      );
    }
    notifyListeners();
  }

  void deleteCart(int productId, context) {
    cartItems.removeWhere((element) => element.id == productId);
    showStyledBottomMessage(
      context,
      "Removed",
      "Item removed from cart",
      isSuccess: true,
    );
    notifyListeners();
  }

  double get totalAmount {
    return cartItems.fold(
      0,
      (previousValue, element) => previousValue + element.price,
    );
  }
}
