// first_app/components/my_button.dart
import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final void Function()? onTap;
  final Widget child;
  const MyButton({super.key,required this.onTap,required this.child,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child:Container(
        padding: const EdgeInsets.all(25), // Added padding
        decoration: BoxDecoration( // Added decoration for visibility
          color: Colors.blueGrey[800], // Example color
          borderRadius: BorderRadius.circular(12), // Rounded corners
        ),
        child:child,
      )
    );
  }
}