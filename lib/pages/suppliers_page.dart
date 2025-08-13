import 'package:first_app/components/add_supplier_popup.dart';
import 'package:first_app/components/add_wholesaler_popup.dart';
import 'package:first_app/components/my_drawer.dart';
import 'package:flutter/material.dart';

class SuppliersPage extends StatelessWidget {
  const SuppliersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Suppliers"),
      ),
      drawer: const MyDrawer(),
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AddSupplierPopup(),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(25.0),
            child: Text(
              "Add and manage your trusted suppliers",
              style: TextStyle(color: Colors.amber),
            ),
          ),
          const SizedBox(height: 25),
          // Placeholder content for now
          const Center(
            child: Text(
              "No suppliers added yet.",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
