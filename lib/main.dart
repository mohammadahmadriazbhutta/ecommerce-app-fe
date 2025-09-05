import 'package:ecommerceapp/auth/forget.dart';
import 'package:ecommerceapp/auth/login.dart';
import 'package:ecommerceapp/auth/profile.dart';
import 'package:ecommerceapp/auth/register.dart';
import 'package:ecommerceapp/firebase_options.dart';
import 'package:ecommerceapp/view/cart.dart';
import 'package:ecommerceapp/view/checkout_page.dart';
import 'package:ecommerceapp/view/order_confirmation.dart';
import 'package:ecommerceapp/view/product_listening.dart';
import 'package:ecommerceapp/view/products_detail.dart';
import 'package:ecommerceapp/view/search_page.dart';
import 'package:ecommerceapp/view/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My E-Commerce App",
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey.shade50,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: "/splash",
      routes: {
        "/splash": (context) => const SplashPage(),
        "/login": (context) => const LoginPage(),
        "/register": (context) => const RegisterPage(),
        "/forgot": (context) => const ForgotPasswordPage(),
        "/products": (context) =>
            const ProductListingPage(category: "All", userRole: 'role'),
        "/search": (context) => const SearchPage(),
        "/cart": (context) => const CartPage(),
        "/checkout": (context) => const CheckoutPage(),
        "/confirmation": (context) => const OrderConfirmationPage(),
        "/profile": (context) => const ProfilePage(),
      },
      onGenerateRoute: (settings) {
        // Product Detail Navigation
        if (settings.name == "/productDetail") {
          final args = settings.arguments as Map<String, String>;
          return MaterialPageRoute(
            builder: (context) {
              return ProductDetailPage(product: args);
            },
          );
        }

        // Optional: handle unknown routes
        return MaterialPageRoute(builder: (context) => const LoginPage());
      },
    );
  }
}
