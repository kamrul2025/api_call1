class ProductModel {
  late String id;
  late String product_name;
  late int code;
  late String image;
  late int quantity;
  late int totalPrice;
  late int price;
  ProductModel.fromJson(Map<String, dynamic> productJson) {
    id = productJson['_id'];
    product_name = productJson['ProductName'];
    code = productJson['ProductCode'];
    quantity = productJson['Qty'];
    image = productJson['Img'];
    price = productJson['UnitPrice'];
    totalPrice = productJson['TotalPrice'];
  }
}
