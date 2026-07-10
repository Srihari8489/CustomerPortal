import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ProductUi extends StatefulWidget {
  const ProductUi({super.key});

  @override
  State<ProductUi> createState() => _ProductUiState();
}

class _ProductUiState extends State<ProductUi> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://itconnects.in/'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: WebViewWidget(controller: controller)),
    );
  }
}
