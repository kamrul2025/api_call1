import 'dart:convert';

import 'package:api_call/models/product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../utlis/url.dart';
import '../widget/snackbar_messenger.dart';

class UpdateProduct extends StatefulWidget {
  const UpdateProduct({super.key, required this.product});
  final ProductModel product;

  @override
  State<UpdateProduct> createState() => _UpdateProductState();
}

class _UpdateProductState extends State<UpdateProduct> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameCon = TextEditingController();
  final TextEditingController _code = TextEditingController();
  final TextEditingController _unitPrice = TextEditingController();
  final TextEditingController _quantity = TextEditingController();
  final TextEditingController _imageUrl = TextEditingController();
  bool _isUpdating = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _nameCon.text = widget.product.product_name;
    _code.text = widget.product.code.toString();
    _unitPrice.text = widget.product.price.toString();
    _quantity.text = widget.product.quantity.toString();
    _imageUrl.text = widget.product.image;
  }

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
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter Code" : null,
                ),
                TextFormField(
                  controller: _nameCon,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Product Name',
                    labelText: 'Product Name',
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter Name" : null,
                ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: _unitPrice,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Unit Price',
                    labelText: 'Unit Price',
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter Price" : null,
                ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: _quantity,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Quantity ',
                    labelText: 'Quantity',
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter Quantity" : null,
                ),

                TextFormField(
                  controller: _imageUrl,
                  decoration: InputDecoration(
                    hintText: 'Image URL ',
                    labelText: 'Image URL',
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? "Enter Image Url" : null,
                ),
                SizedBox(height: 8),
                Visibility(
                  visible: _isUpdating == false,
                  replacement: CircularProgressIndicator(),
                  child: FilledButton(
                    onPressed: _updateProduct,
                    child: Text('Update '),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _updateProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isUpdating = true;
    });

    Uri uri = Uri.parse(Urls.updateProductUrl(widget.product.id));

    Map<String, dynamic> body = {
      "ProductName": _nameCon.text,
      "ProductCode": int.parse(_code.text),
      "Img": _imageUrl.text,
      "Qty": int.parse(_quantity.text),
      "UnitPrice": double.parse(_unitPrice.text),
      "TotalPrice": (int.parse(_quantity.text) * double.parse(_unitPrice.text))
          .toInt(),
    };

    Response response = await post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );

    setState(() {
      _isUpdating = false;
    });

    if (response.statusCode == 200) {
      Navigator.pop(context, true);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Product Updated Successfully!')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Update Failed: ${response.statusCode}')),
      );
    }

    debugPrint("Status Code: ${response.statusCode}");
    debugPrint("Response Body: ${response.body}");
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
