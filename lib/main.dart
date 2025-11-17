import 'package:flutter/material.dart';
import 'package:get/get.dart';

// THEME
import 'theme/app_theme.dart';

// SPLASH
import 'pages/splash/splash_page.dart';

// AUTH
import 'pages/auth/login_page.dart';
import 'pages/auth/signup_page.dart';
import 'pages/auth/forgot_password_page.dart';

// HOME
import 'pages/home/home_page.dart';

// PRODUCT
import 'pages/product/product_catalog_page.dart';
import 'pages/product/product_detail_page.dart';

// CART
import 'pages/cart/cart_page.dart';

// Checkout
import 'pages/checkout/checkout_page.dart';

// API
import 'pages/api/api_products_page.dart';
import 'pages/api/api_detail_page.dart';

void main() {
  runApp(const KurniaStoreApp());
}

class KurniaStoreApp extends StatelessWidget {
  const KurniaStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "KurniaStore",
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),

      /// Mulai aplikasi dari Splash Screen
      initialRoute: '/splash',

      getPages: [
        // 🔵 SPLASH
        GetPage(name: '/splash', page: () => const SplashPage()),

        // 🟦 AUTH
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/signup', page: () => const SignupPage()),
        GetPage(name: '/forgot-password', page: () => const ForgotPasswordPage()),

        // 🏠 HOME
        GetPage(name: '/home', page: () => const HomePage()),

        // 🛍 PRODUCT LIST
        GetPage(name: '/product-catalog', page: () => ProductCatalogPage()),

        // 🛍 DETAIL PRODUK
        GetPage(name: '/product-detail', page: () => const ProductDetailPage()),

        // 🛒 CART PAGE (Keranjang)
        GetPage(name: '/cart', page: () => const CartPage()),
        GetPage(name: '/checkout', page: () => const CheckoutPage()),


        // 🌐 API LIST
        GetPage(name: '/api-products', page: () => const ApiProductsPage()),

        // 🌐 API DETAIL — menggunakan argument
        GetPage(
          name: '/api-detail',
          page: () {
            final item = Get.arguments; // ambil data dari push
            return ApiDetailPage(item: item);
          },
        ),
      ],
    );
  }
}
