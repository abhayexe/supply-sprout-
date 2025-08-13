import 'package:flutter/material.dart';

class AddWholesalerPopup extends StatefulWidget {
  const AddWholesalerPopup({super.key});

  @override
  State<AddWholesalerPopup> createState() => _AddWholesalerPopupState();
}

class _AddWholesalerPopupState extends State<AddWholesalerPopup> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String contact = '';
  String company = '';

  void handleSave() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // You can now send this data to your provider or database
      Navigator.pop(context); // Close the popup
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wholesaler added successfully!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Wholesaler"),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Wholesaler Name
            TextFormField(
              decoration: const InputDecoration(labelText: "Name"),
              validator: (value) =>
                  value == null || value.isEmpty ? "Enter a name" : null,
              onSaved: (value) => name = value!,
            ),

            // Company Name
            TextFormField(
              decoration: const InputDecoration(labelText: "Company"),
              validator: (value) =>
                  value == null || value.isEmpty ? "Enter company name" : null,
              onSaved: (value) => company = value!,
            ),

            // Contact Info
            TextFormField(
              decoration: const InputDecoration(labelText: "Contact Number"),
              validator: (value) => value == null || value.isEmpty
                  ? "Enter contact number"
                  : null,
              onSaved: (value) => contact = value!,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: handleSave,
          child: const Text("Save"),
        ),
      ],
    );
  }
}
