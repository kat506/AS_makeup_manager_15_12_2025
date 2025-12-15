import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/makeup_product.dart';

class MakeupService {
  final String baseUrl =
      'http://10.0.2.2:5221/api/MakeupProducts';

  // READ
  Future<List<MakeupProduct>> getProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    final List data = json.decode(response.body);
    return data.map((e) => MakeupProduct.fromJson(e)).toList();
  }

  // CREATE ✅
  Future<void> addProduct(MakeupProduct product) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toCreateJson()),
    );

    debugPrint('CREATE STATUS: ${response.statusCode}');
    debugPrint('CREATE BODY: ${response.body}');

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Error al crear producto');
    }
  }

  // UPDATE ✅
  Future<void> updateProduct(MakeupProduct product) async {
    final response = await http.put(
      Uri.parse('$baseUrl/${product.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toUpdateJson()),
    );

    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('Error al actualizar producto');
    }
  }

  // DELETE
  Future<void> deleteProduct(int id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
