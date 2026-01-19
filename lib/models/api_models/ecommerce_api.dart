import 'package:flutter_app/models/api_models/product.dart';

class EcommerceApi {
  String success;
  String message;
  List<Product> data;

  EcommerceApi({
    required this.success,
    required this.message,
    required this.data,
  });
}
