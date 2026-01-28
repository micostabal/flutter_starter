import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class SwiperPage extends StatelessWidget {
  const SwiperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swiper')),
      drawer: const AppDrawer(),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.blue,
                child: Center(child: Text("Title for section")),
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                child: GestureDetector(
                  onHorizontalDragEnd: (details) {
                    if (details.primaryVelocity! < 0) {
                      debugPrint("Swipe left");
                    } else if (details.primaryVelocity! > 0) {
                      debugPrint("Swipe right");
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      border: Border.all(width: 2, color: Colors.red),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(child: Text("Swipe here")),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.blue,
                child: Center(child: Text("xscksck")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
