import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/makeup_product.dart';
import '../viewmodels/makeup_viewmodel.dart';
import '../views/product_form_view.dart';

class ProductCard extends StatelessWidget {
  final MakeupProduct product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<MakeupViewModel>();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        title: Text(product.name),
        subtitle: Text('${product.brand} • ${product.category}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('\$${product.price}'),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductFormView(product: product),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                await vm.deleteProduct(product.id!);
              },
            ),
          ],
        ),
      ),
    );
  }
}