import 'package:first_app/components/my_list_tile.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(
                child: Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              MyListTile(
                text: "Shop",
                icon: Icons.home,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/shop_page');
                },
              ),
              MyListTile(
                text: "Cart",
                icon: Icons.shopping_basket_rounded,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/cart_page');
                },
              ),
              MyListTile(
                text: "Wholesalers",
                icon: Icons.store,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/wholesaler_page');
                },
              ),
              MyListTile(
                text: "Suppliers",
                icon: Icons.local_shipping,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/suppliers_page');
                },
              ),
              MyListTile(
                text: "Shipment Tracking",
                icon: Icons.local_offer_outlined,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/shipment_tracking');
                },
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 25.0),
            child: MyListTile(
              text: "Exit",
              icon: Icons.logout,
              onTap: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/intro_page',
                (route) => false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
