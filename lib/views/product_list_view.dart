import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/makeup_viewmodel.dart';
import '../models/makeup_product.dart';
import 'product_form_view.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MakeupViewModel>();

    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.filteredProducts.isEmpty) {
      return const Center(child: Text('No hay productos'));
    }

    return ListView.builder(
      itemCount: vm.filteredProducts.length,
      itemBuilder: (_, i) {
        final MakeupProduct p = vm.filteredProducts[i];

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            title: Text(p.name),
            subtitle: Text('${p.brand} • ${p.category}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('\$${p.price.toStringAsFixed(2)}'),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductFormView(product: p),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await vm.deleteProduct(p.id!);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}