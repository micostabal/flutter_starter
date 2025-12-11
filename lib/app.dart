import 'package:flutter/material.dart';
import 'router/app_router.dart';

class FlutterStarter extends StatelessWidget {
  const FlutterStarter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Starter',
      debugShowCheckedModeBanner: false,

      // Initial route
      initialRoute: AppRouter.home,

      // Where all the routes are defined
      routes: AppRouter.routes,
    );
  }
}
