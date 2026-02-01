import 'package:flutter/material.dart';
import 'package:flutter_food_delivery_app/controller/cart_controller.dart';
import 'package:flutter_food_delivery_app/controller/popular_product_controller.dart';
import 'package:flutter_food_delivery_app/pages/cart/cart_page.dart';
// import 'package:flutter_food_delivery_app/home/main_food_page.dart';
import 'package:flutter_food_delivery_app/pages/home/food/popular_food_detail.dart';
import 'package:flutter_food_delivery_app/pages/home/food/recommended_food_detail.dart';
import 'package:flutter_food_delivery_app/pages/home/food_page_body.dart';
import 'package:flutter_food_delivery_app/pages/home/main_food_page.dart';
import 'package:flutter_food_delivery_app/pages/splash/splash_page.dart';
import 'package:flutter_food_delivery_app/routes/route_helper.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get.dart';
import 'controller/recommended_product_controller.dart';
import 'helper/dependencies.dart' as dep;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Get.find<CartController>().getCartData();
    return GetBuilder<PopularProductController>(
      builder: (_) {
        return GetBuilder<RecommendedProductController>(builder: (_) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            home: SplashScreen(),
            initialRoute: RouteHelper.getSplashPage(),
            getPages: RouteHelper.routes,
          );
        });
      },
    );
  }
}
