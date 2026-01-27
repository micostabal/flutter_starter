import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      drawer: const AppDrawer(),
      body: Center(
        child: Column(
          children: [
            const Text("Search page"),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/products/details',
                  arguments: '123', // int or uuid
                );
              },
              child: Text("See product"),
            ),
          ],
        ),
      ),
    );
  }
}
