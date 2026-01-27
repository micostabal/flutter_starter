import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User')),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Row(
              children: [
                Expanded(
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(
                      "https://pbs.twimg.com/profile_images/1593304942210478080/TUYae5z7_400x400.jpg",
                    ),
                    minRadius: 50,
                    maxRadius: 75,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [Text('John Smith'), Text('21 years old')],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: const Text('John Smith'),
            ),
          ),
          Expanded(child: const Text("Some other section"), flex: 1),
        ],
      ),
    );
  }
}
