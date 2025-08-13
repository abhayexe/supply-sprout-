import 'package:first_app/components/add_wholesaler_popup.dart';
import 'package:first_app/components/my_drawer.dart';
import 'package:flutter/material.dart';

class WholesalerPage extends StatelessWidget {
  const WholesalerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Wholesalers"),
      ),
      drawer: const MyDrawer(),
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AddWholesalerPopup(),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(25.0),
            child: Text(
              "Add and manage your trusted wholesalers",
              style: TextStyle(color: Colors.amber),
            ),
          ),
          const SizedBox(height: 25),
          // Placeholder content for now
          const Center(
            child: Text(
              "No wholesalers added yet.",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
