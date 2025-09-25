import 'package:flutter/material.dart';
import 'package:machine_test_ociuz/injector.dart';
import 'package:machine_test_ociuz/presentation/manager/controller/cart_controller.dart';
import 'package:machine_test_ociuz/presentation/manager/controller/products_controller.dart';
import 'package:machine_test_ociuz/presentation/routes/app_routes.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ProductsController(sl())),
        ChangeNotifierProvider(create: (context) => CartController(),)

      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: AppRoutes.routes,
      ),
    );
  }
}
