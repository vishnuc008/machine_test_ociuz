import 'package:go_router/go_router.dart';
import 'package:machine_test_ociuz/data/remote/modals/response/products_modal.dart';
import 'package:machine_test_ociuz/presentation/pages/addto_cart_page.dart';
import 'package:machine_test_ociuz/presentation/pages/homepage.dart';
import 'package:machine_test_ociuz/presentation/pages/login_page.dart';
import 'package:machine_test_ociuz/presentation/pages/product_detailed_page.dart';
import 'package:machine_test_ociuz/presentation/pages/splash_page.dart';
import 'package:machine_test_ociuz/presentation/routes/app_pages.dart';

class AppRoutes {
  static GoRouter routes = GoRouter(
    initialLocation: AppPages.splash,
    routes: [
      GoRoute(path: AppPages.homepage, builder: (context, state) => Homepage()),
      GoRoute(
        path: AppPages.productdetailedpage,
        builder: (context, state) {
          final ProductResponseModal product =
              state.extra as ProductResponseModal;
          return ProductDetailedPage(product: product);
        },
      ),
      GoRoute(path: AppPages.addtocartpage, builder: (context, state) => AddtoCartPage()),
      GoRoute(path: AppPages.loginpage, builder: (context, state) => LoginScreen()),
      GoRoute(path: AppPages.splash, builder: (context, state) => SplashScreen()),
    ],
  );
}
