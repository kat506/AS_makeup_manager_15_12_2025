import 'package:flutter/material.dart';
import '../models/makeup_product.dart';
import '../services/makeup_service.dart';

class MakeupViewModel extends ChangeNotifier {
  final MakeupService _service = MakeupService();

  List<MakeupProduct> products = [];
  List<MakeupProduct> filteredProducts = [];

  bool isLoading = false;

  String searchQuery = '';
  String selectedCategory = 'Todas';

  // ======================
  // MÉTRICAS WOW
  // ======================

  double get totalSpent =>
      products.fold(0, (sum, p) => sum + p.price);

  int get totalProducts => products.length;

  List<String> get categories {
    final cats = products.map((e) => e.category).toSet().toList();
    cats.sort();
    return ['Todas', ...cats];
  }

  String get topCategory {
    if (products.isEmpty) return '-';

    final map = <String, int>{};
    for (var p in products) {
      map[p.category] = (map[p.category] ?? 0) + 1;
    }

    return map.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }

  // ======================
  // CRUD
  // ======================

  Future<void> loadProducts() async {
    isLoading = true;
    notifyListeners();

    products = await _service.getProducts();
    applyFilters();

    isLoading = false;
    notifyListeners();
  }

  Future<void> addProduct(MakeupProduct product) async {
    await _service.addProduct(product);
    await loadProducts();
  }

  Future<void> updateProduct(MakeupProduct product) async {
    await _service.updateProduct(product);
    await loadProducts();
  }

  Future<void> deleteProduct(int id) async {
    await _service.deleteProduct(id);
    await loadProducts();
  }

  // ======================
  // FILTROS + BÚSQUEDA
  // ======================

  void setSearch(String value) {
    searchQuery = value;
    applyFilters();
  }

  void setCategory(String value) {
    selectedCategory = value;
    applyFilters();
  }

  void applyFilters() {
    filteredProducts = products.where((p) {
      final matchSearch = p.name
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      final matchCategory =
          selectedCategory == 'Todas' ||
              p.category == selectedCategory;

      return matchSearch && matchCategory;
    }).toList();

    notifyListeners();
  }
}