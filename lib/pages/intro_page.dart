// ignore_for_file: prefer_const_constructors

import 'package:first_app/components/my_button.dart';
import 'package:flutter/material.dart';


class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // ignore: prefer_const_literals_to_create_immutables
          children: [
            Icon(Icons.shopping_bag,
            size: 72,
            color: Colors.black,
            ),

            const SizedBox(height: 25),

            const Text("SupplySprout",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),

            const SizedBox(height: 10),
            Text("Connecting Markets"),

            const SizedBox(height: 25),

            MyButton(onTap: ()=>Navigator.pushNamed(context, '/shop_page'), child: Icon(Icons.arrow_forward))
          ],
        ),
      ),
    );
  }
}