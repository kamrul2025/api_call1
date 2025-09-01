import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../widget/snackbar_messenger.dart';

class add_New_Product extends StatefulWidget {
  const add_New_Product({super.key});

  @override
  State<add_New_Product> createState() => _add_New_ProductState();
}

class _add_New_ProductState extends State<add_New_Product> {
  bool _add_pRODUCT_progrecwss = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameCon = TextEditingController();
  final TextEditingController _code = TextEditingController();
  final TextEditingController _unitPrice = TextEditingController();
  final TextEditingController _quantity = TextEditingController();
  final TextEditingController _imageUrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 8,
              children: [
                TextFormField(
                  controller: _code,

                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Product Code',
                    labelText: 'Product Code',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter your value';
                    }
                    return null;
                  },
                ),

                TextFormField(
                  controller: _nameCon,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Product Name',
                    labelText: 'Product Name',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter your value';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: _unitPrice,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Unit Price',
                    labelText: 'Unit Price',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter your value';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: _quantity,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Quantity ',
                    labelText: 'Quantity',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter your value';
                    }
                    return null;
                  },
                ),

                TextFormField(
                  controller: _imageUrl,
                  decoration: InputDecoration(
                    hintText: 'Image URL ',
                    labelText: 'Image URL',
                  ),
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return 'Enter your value';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 8),
                Visibility(
                  visible: _add_pRODUCT_progrecwss == false,
                  replacement: CircularProgressIndicator(),
                  child: FilledButton(
                    onPressed: _onTapAddProductButton,
                    child: Text('Add New'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTapAddProductButton() async {
    if (_formKey.currentState?.validate() == false) {
      return;
    }
    _add_pRODUCT_progrecwss = true;
    setState(() {});
    //Prepare Url to request
    Uri uri = Uri.parse('http://35.73.30.144:2008/api/v1/CreateProduct');
    //prepare to request
    int totalPrice = int.parse(_unitPrice.text) * int.parse(_quantity.text);
    Map<String, dynamic> requestBody = {
      "ProductName": _nameCon.text.trim(),
      "ProductCode": int.parse(_code.text.trim()),
      "Img": _imageUrl.text.trim(),
      "Qty": int.parse(_quantity.text.trim()),
      "UnitPrice": int.parse(_unitPrice.text.trim()),
      "TotalPrice": totalPrice,
    };
    // request with data
    Response response = await post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestBody),
    );
    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      final decodedjson = jsonDecode(response.body);
      if (decodedjson['status'] == 'success') {
        _clearTextFields();
        snakbar(context, 'Product Created Successful');
      } else {
        String errorMessage = decodedjson['data'];
        snakbar(context, errorMessage);
      }
    }
    _add_pRODUCT_progrecwss = false;
    setState(() {});
  }

  void _clearTextFields() {
    _unitPrice.clear();
    _quantity.clear();
    _imageUrl.clear();
    _code.clear();
    _nameCon.clear();
  }

  @override
  void dispose() {
    _imageUrl.dispose();
    _quantity.dispose();
    _unitPrice.dispose();
    _nameCon.dispose();
    _code.dispose();
    super.dispose();
  }
}
