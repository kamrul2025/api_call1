import 'dart:convert';

import 'package:api_call/models/product.dart';
import 'package:api_call/screens/update_Product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../utlis/url.dart';
import '../widget/Product_Iteam.dart';
import 'add_New_Product.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ProductModel> _productList = [];
  bool _getProductInProgress = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _grtProductList();
  }

  Future<void> _grtProductList() async {
    _productList.clear();
    _getProductInProgress = true;
    setState(() {});
    Uri uri = Uri.parse(Urls.getProductList);
    Response response = await get(uri);
    debugPrint(response.statusCode.toString());
    debugPrint(response.body);
    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);
      for (Map<String, dynamic> productJson in decodedJson['data']) {
        ProductModel product = ProductModel.fromJson(productJson);
        _productList.add(product);
      }
    }
    _getProductInProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
        actions: [
          IconButton(
            onPressed: () {
              _grtProductList();
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Visibility(
        visible: _getProductInProgress == false,
        replacement: Center(child: CircularProgressIndicator()),
        child: ListView.separated(
          itemCount: _productList.length,
          itemBuilder: (context, index) {
            return Product_Iteam(
              product: _productList[index],
              refreshProductList: () {
                _grtProductList();
              },
            );
          },
          separatorBuilder: (context, index) {
            return Divider(indent: 70);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => add_New_Product()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
