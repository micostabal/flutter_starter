import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool config1 = true;
  bool config2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      drawer: const AppDrawer(),
      body: Center(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text("Some config here"),
                Switch(
                  value: config1,
                  onChanged: (bool value) {
                    setState(() {
                      config1 = value;
                      debugPrint("Switch config1 is now: $value");
                    });
                  },
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text("Other config here"),
                Switch(
                  value: config2,
                  onChanged: (bool value) {
                    setState(() {
                      config2 = value;
                      debugPrint("Switch config2 is now: $value");
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
