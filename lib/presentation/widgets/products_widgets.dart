import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:machine_test_ociuz/core/response_classify.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/presentation/manager/controller/cart_controller.dart';
import 'package:machine_test_ociuz/presentation/manager/controller/products_controller.dart';
import 'package:machine_test_ociuz/presentation/routes/app_pages.dart';
import 'package:machine_test_ociuz/presentation/themes/app_colors.dart';
import 'package:provider/provider.dart';

class ProductsWidgets extends StatefulWidget {
  const ProductsWidgets({super.key});

  @override
  State<ProductsWidgets> createState() => _ProductsWidgetsState();
}

class _ProductsWidgetsState extends State<ProductsWidgets> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final productsController = Provider.of<ProductsController>(context);

    if (productsController.allProductState.status == Status.LOADING) {
      return Column(
        children: [
          SizedBox(height: h * 0.3),
          Center(
            child: LoadingAnimationWidget.threeArchedCircle(
              color: AppColors.red,
              size: h * 0.04,
            ),
          ),
        ],
      );
    }

    if (productsController.allProductState.status == Status.ERROR) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 50),
            SizedBox(height: 16),
            Text(
              "Something went wrong",
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),
          ],
        ),
      );
    }

    if (productsController.allProductState.status == Status.COMPLETED) {
      final products = productsController.allProductState.data ?? [];

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          return ProductCard(modal: products[index]);
        },
      );
    }
    return const SizedBox();
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.modal});
  final ProductResponseModal modal;

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        context.push(AppPages.productdetailedpage, extra: modal);
      },
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: h * 0.14,
                width: w,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  color: AppColors.blue.withOpacity(0.1),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Image(
                        image: NetworkImage(modal.image),
                        fit: BoxFit.cover, // optional
                      ),
                    ),
                    Positioned(
                      top: h * 0.01,
                      right: w * 0.03,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.favorite_border,
                          size: 20,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Product Details
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        modal.title.length > 40
                            ? '${modal.title.substring(0, 40)}...'
                            : modal.title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: w * 0.035,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: h * 0.01),
                      Text(
                        (modal.description.length) > 60
                            ? '${modal.description.substring(0, 60)}...'
                            : modal.description,
                        style: GoogleFonts.poppins(
                          fontSize: w * 0.026,
                          color: Colors.grey[600],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const Spacer(),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Price
                          Text(
                            '\$${modal.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppColors.red,
                            ),
                          ),

                          // Add to Cart Button
                          Container(
                            height: 32,
                            width: 32,
                            decoration: BoxDecoration(
                              color: AppColors.red,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                final cartController =
                                    Provider.of<CartController>(
                                      context,
                                      listen: false,
                                    );
                                cartController.addToCart(modal, context);
                              },
                              icon: const Icon(
                                Icons.add_shopping_cart,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
