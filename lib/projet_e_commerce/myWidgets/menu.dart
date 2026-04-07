import 'package:flutter/material.dart';

class MenuDrawer extends StatelessWidget {
  final Function(int)? onTabSelected;
  const MenuDrawer({super.key, this.onTabSelected});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 6, 191, 237),
            ),
            accountName: const Text(
              "Mokhles Tarmiz",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text("mokhles@example.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                size: 40,
                color: const Color.fromARGB(255, 6, 191, 237),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text("Accueil"),
            onTap: () {
              Navigator.pop(context);
              if (onTabSelected != null) onTabSelected!(0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag_outlined),
            title: const Text("Tous les produits"),
            onTap: () {
              Navigator.pop(context);
              if (onTabSelected != null) onTabSelected!(1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart_outlined),
            title: const Text("Mon Panier"),
            onTap: () {
              Navigator.pop(context);
              if (onTabSelected != null) onTabSelected!(2);
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: const Text("Favoris"),
            onTap: () {
              Navigator.pop(context);
              if (onTabSelected != null) onTabSelected!(3);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text("Paramètres"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text("Aide & Support"),
            onTap: () {},
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              "Déconnexion",
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {},
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
