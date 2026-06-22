import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {

  static const String baseUrl =
      "https://YOURPROJECT.mockapi.io";

  // GET PRODUCTS

  static Future<List<ProductModel>>
  getProducts() async {

    final response = await http.get(
      Uri.parse("$baseUrl/products"),
    );

    if(response.statusCode == 200){

      List data = jsonDecode(response.body);

      return data
          .map((e) => ProductModel.fromJson(e))
          .toList();

    } else {

      throw Exception("Failed to load products");

    }
  }
}