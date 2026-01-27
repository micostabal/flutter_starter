import 'package:flutter/material.dart';
import '../presentation/pages/home_page.dart';
import '../presentation/pages/user_page.dart';
import '../presentation/pages/form_page.dart';
import '../presentation/pages/search_page.dart';
import '../presentation/pages/product_details_page.dart';
import '../presentation/pages/settings_page.dart';

class AppRouter {
  static const home = '/';
  static const user = '/user';
  static const form = '/form';
  static const search = '/search';
  static const product_details = '/products/details';
  static const settings = '/settings';

  static final routes = <String, WidgetBuilder>{
    home: (context) => const HomePage(),
    user: (context) => const UserPage(),
    form: (context) => const FormPage(),
    search: (context) => const SearchPage(),
    product_details: (context) => const ProductDetailsPage(),
    settings: (context) => const SettingsPage(),
  };
}
