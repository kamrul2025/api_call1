import 'package:api_call/models/product.dart';
import 'package:api_call/screens/update_Product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../utlis/url.dart';

class Product_Iteam extends StatefulWidget {
  const Product_Iteam({
    super.key,
    required this.product,
    required this.refreshProductList,
  });
  final ProductModel product;
  final VoidCallback refreshProductList;

  @override
  State<Product_Iteam> createState() => _Product_IteamState();
}

class _Product_IteamState extends State<Product_Iteam> {
  bool _deleteInprogress = false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        width: 30,
        widget.product.image,
        errorBuilder: (_, __, ___) {
          return Icon(Icons.error_outline_rounded, size: 30);
        },
      ),
      title: Text(widget.product.product_name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text('Code :${widget.product.code}'),
          Row(
            spacing: 16,
            children: [
              Text('Quantity :${widget.product.quantity}'),
              Text('Unit price :${widget.product.price}'),
            ],
          ),
        ],
      ),
      trailing: Visibility(
        visible: _deleteInprogress == false,
        replacement: CircularProgressIndicator(),

        child: PopupMenuButton<ProductOption>(
          itemBuilder: (context) {
            return [
              PopupMenuItem(value: ProductOption.update, child: Text('Update')),
              PopupMenuItem(value: ProductOption.delete, child: Text('Delete')),
            ];
          },
          onSelected: (ProductOption selectedOption) {
            if (selectedOption == ProductOption.delete) {
              _deleteProduct();
            } else if (selectedOption == ProductOption.update) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UpdateProduct(product: widget.product),
                ),
              ).then((value) {
                if (value == true) {
                  widget
                      .refreshProductList(); // শুধু update success হলে refresh হবে
                }
              });
            }
          },
        ),
      ),
    );
  }

  Future<void> _deleteProduct() async {
    _deleteInprogress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.deleteProductUrl(widget.product.id));
    Response response = await get(uri);

    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      widget.refreshProductList();
    }
    _deleteInprogress = false;
    setState(() {});
  }
}

enum ProductOption { update, delete }
