import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/makeup_viewmodel.dart';
import 'product_list_view.dart';
import 'product_form_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MakeupViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('GlowUp Manager ✨')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // MÉTRICAS
            Row(
              children: [
                _metric('💰 Total', '\$${vm.totalSpent.toStringAsFixed(2)}'),
                const SizedBox(width: 10),
                _metric('💄 Productos', vm.totalProducts.toString()),
                const SizedBox(width: 10),
                _metric('🏷️ Top', vm.topCategory),
              ],
            ),
            const SizedBox(height: 20),

            // BUSCADOR
            TextField(
              decoration: const InputDecoration(
                hintText: 'Buscar producto...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: vm.setSearch,
            ),
            const SizedBox(height: 10),

            // FILTRO
            DropdownButtonFormField<String>(
              value: vm.selectedCategory,
              items: vm.categories
                  .map(
                    (c) => DropdownMenuItem(
                  value: c,
                  child: Text(c),
                ),
              )
                  .toList(),
              onChanged: (v) => vm.setCategory(v!),
              decoration: const InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),
            const Expanded(child: ProductListView()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormView()),
          );
        },
      ),
    );
  }

  Widget _metric(String title, String value) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}