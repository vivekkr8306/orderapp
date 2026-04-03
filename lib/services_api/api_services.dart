import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/product.dart';

class ApiService {
  static const String url =
      "https://mocki.io/v1/ce5f60e2-7d3e-4d1a-9c7b-5d1a6d0f1234";

  static Future<List<Product>> fetchProducts() async {
    await Future.delayed(Duration(seconds: 2));

    return [
      Product(name: "Art Resin Hardener 2:1 (1.5 Kg)", price: 1399, moq: 1),
      Product(name: "Casting Resin Liquid 3:1 (1.2 Kg)", price: 999, moq: 1),
      Product(name: "UV Resin Kit with Lamp", price: 699, moq: 1),
      Product(name: "Resin Coaster Making Kit", price: 399, moq: 2),
      Product(name: "Resin Jewellery Making Kit", price: 499, moq: 2),
      Product(name: "Air Dry Clay 1 Kg (White)", price: 499, moq: 3),
      Product(name: "Polymer Clay Kit (Multicolor)", price: 799, moq: 2),
      Product(name: "Acrylic Metallic Paint Set", price: 599, moq: 2),
      Product(name: "Alcohol Markers Set (24 Colors)", price: 899, moq: 1),
      Product(name: "Mica Powder Pigment Set", price: 149, moq: 5),

    ];
  }
}