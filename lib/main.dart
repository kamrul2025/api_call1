import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'screens/home_Screen.dart';

void main() {
  runApp(ProductCrud());
}

class ProductCrud extends StatelessWidget {
  const ProductCrud({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.purple),
      title: 'Crud App',
      home: HomeScreen(),
    );
  }
}
