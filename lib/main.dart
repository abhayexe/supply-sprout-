// main.dart
import 'package:first_app/pages/suppliers_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:first_app/models/shop.dart'; // Import your Shop model
import 'package:first_app/pages/intro_page.dart'; // Import your IntroPage
import 'package:first_app/pages/shop_page.dart'; // Import your ShopPage
import 'package:first_app/pages/cart_page.dart'; // Import your CartPage
import 'package:first_app/pages/wholesaler_page.dart';
import 'package:first_app/pages/suppliers_page.dart';
import 'package:first_app/pages/shipment_tracking.dart';

void main() {
  runApp(
    // IMPORTANT: Provide the Shop model to the widget tree
    ChangeNotifierProvider(
      create: (context) => Shop(), // Create an instance of your Shop model
      child: const MyApp(), // Your main application widget
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Optional: Hide debug banner
      home: const IntroPage(), // Start with your IntroPage
      routes: {
        // Define your application routes
        '/intro_page': (context) => const IntroPage(),
        '/shop_page': (context) => const ShopPage(),
        '/cart_page': (context) => const CartPage(),
        '/wholesaler_page': (context) => const WholesalerPage(),
        '/suppliers_page': (context) => const SuppliersPage(),
        '/shipment_tracking': (context) => const ShipmentTrackingPage(),
      },
      theme: ThemeData(
        // Optional: Define your app theme
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
    );
  }
}
