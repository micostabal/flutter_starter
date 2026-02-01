import 'package:flutter/material.dart';
import '../../../router/app_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Flutter Starter',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),

          // Login
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Login'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.login);
            },
          ),

          // Home
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.home);
            },
          ),

          // User
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('User'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.user);
            },
          ),

          // Search
          ListTile(
            leading: const Icon(Icons.zoom_in_outlined),
            title: const Text('Search'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.search);
            },
          ),

          // Form
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Form'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.form);
            },
          ),

          // Swiper
          ListTile(
            leading: const Icon(Icons.swipe),
            title: const Text('Swiper'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.swiper);
            },
          ),

          // Settings
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRouter.settings);
            },
          ),
        ],
      ),
    );
  }
}
