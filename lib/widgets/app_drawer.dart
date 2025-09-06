import 'package:flutter/material.dart';
import 'package:yugioh_api/main.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Text(
              'Navigation',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Rick And Morty'),
            onTap: () {
              Navigator.of(context).pop(); // Close drawer
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) =>
                      CharacterHomePage(), // Replace with your target widget
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Yu Gi Oh'),
            onTap: () {
              Navigator.of(context).pop(); // Close drawer
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) =>
                      CharacterHomePage(), // Replace with your target widget
                ),
              );
            },
          ),
          // Add more ListTiles for other screens
        ],
      ),
    );
  }
}
