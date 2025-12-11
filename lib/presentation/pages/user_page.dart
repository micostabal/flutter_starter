import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User')),
      drawer: const AppDrawer(),
      body: const Center(child: Text('This is the User Page')),
    );
  }
}
