import 'dart:convert';

import 'package:firstproject/model/ProductModel.dart';
import 'package:http/http.dart' as http;

import 'package:firstproject/model/Sale.dart';

class SalesService {
  final String baseUrl = "http://localhost:8085/api/sales/";

  Future<List<Sale>> getAllSales() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => Sale.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load sales');
    }
  }

  Future<List<Sale>> getAllSalesForSalesProduct() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => Sale.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load sales for products');
      }
    } catch (error) {
      throw Exception('Error occurred: $error');
    }
  }
}

class CreateSalesService {
  final String apiUrl = 'http://localhost:8085/api/sales/dhanmondi';

  Future<http.Response> createSales(
    String customerName,
    DateTime salesDate,
    int totalPrice,
    int quantity,
    List<Product> products,
  ) async {
    List<Map<String, dynamic>> productJson = products
        .map((product) => product.toJson())
        .toList();
    print(productJson);

    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': ' application/json'},
      body: json.encode({
        'customername': customerName,
        'salesdate': salesDate.toIso8601String(),
        'totalprice': totalPrice,
        'quantity': quantity,
        'product': productJson,
      }),
    );
    return response;
  }

  Future<http.Response> createSalesBananiBranch(
    String customerName,
    DateTime salesDate,
    int totalPrice,
    int quantity,
    List<Product> products,
  ) async {
    List<Map<String, dynamic>> productJson = products
        .map((product) => product.toJson())
        .toList();
    print(productJson);

    final response = await http.post(
      Uri.parse("http://localhost:8085/api/sales/banani"),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'customername': customerName,
        'salesdate': salesDate.toIso8601String(),
        'totalprice': totalPrice,
        'quantity': quantity,
        'product': productJson,
      }),
    );
    return response;
  }

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('http://localhost:8085/api/product/'),
      );

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        print(jsonResponse);
        return jsonResponse
            .map((product) => Product.fromJson(product))
            .toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (error) {
      print('Error fetching products: $error');
      return [];
    }
  }

  Future<Product> updateProductStock(int productId, int quqntity) async {
    final url = Uri.parse('$apiUrl/products/$productId/reduceStock');

    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'quantity': quqntity}),
    );
    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update product stock');
    }
  }
}
