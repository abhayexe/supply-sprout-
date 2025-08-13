// first_app/pages/shop_page.dart
import 'package:first_app/components/my_drawer.dart';
import 'package:first_app/components/my_product_tile.dart';
import 'package:first_app/models/shop.dart'; // Your Shop model
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Assuming this path is correct
// Importing provider for state management

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    // access products in shop
    final shop = context.watch<
        Shop>(); // IMPORTANT: Accessing the Shop model with type parameter
    final products =
        shop.shopProducts; // Getting the list of products from the shop

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Transparent app bar background
        elevation: 0, // No shadow for the app bar
        foregroundColor: Theme.of(context)
            .colorScheme
            .inversePrimary, // App bar icons/text color
        title: const Text("Shop Page"), // Title of the shop page
      ),
      drawer: const MyDrawer(), // Custom drawer for navigation
      backgroundColor: Colors.white, // Background color for the page
      body: Column(
        // Using a Column to arrange elements vertically
        children: [
          // Subtitle for the shop page
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Text(
              "Pick from a curated list of premium products",
              style: TextStyle(color: Colors.amber),
            ),
          ),

          // Product list
          SizedBox(
            height: 550, // Fixed height for the ListView.builder
            child: ListView.builder(
              itemCount: products.length, // Number of items in the list
              scrollDirection: Axis.horizontal, // Horizontal scrolling
              padding: const EdgeInsets.all(15), // Padding around the list
              itemBuilder: (context, index) {
                // get each individual product from shop
                final product = products[index];

                // return as a product tile UI
                return MyProductTile(
                    product:
                        product); // Displaying each product using MyProductTile
              },
            ),
          ),
        ],
      ),
    ); // Scaffold
  }
}
