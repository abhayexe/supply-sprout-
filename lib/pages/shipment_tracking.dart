import 'package:first_app/components/my_drawer.dart';
import 'package:flutter/material.dart';

class ShipmentTrackingPage extends StatelessWidget {
  const ShipmentTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Shipment Tracking"),
      ),
      drawer: const MyDrawer(),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(25.0),
            child: Text(
              "Track your orders and shipment progress here",
              style: TextStyle(color: Colors.amber),
            ),
          ),
          const SizedBox(height: 25),
          const Center(
            child: Text(
              "No shipments to track yet.",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
