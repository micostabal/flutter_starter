import 'package:flutter/material.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  String? productId;
  bool isLoading = true;
  String? productDetails;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    productId ??= ModalRoute.of(context)!.settings.arguments as String;

    _loadProduct();
  }

  Future<void> _loadProduct() async {
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      productDetails = 'Fake product details for ID $productId';
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product $productId')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : Text(productDetails!),
      ),
    );
  }
}
