import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/makeup_product.dart';
import '../viewmodels/makeup_viewmodel.dart';

class ProductFormView extends StatefulWidget {
  final MakeupProduct? product;

  const ProductFormView({super.key, this.product});

  @override
  State<ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameCtrl;
  late TextEditingController _brandCtrl;
  late TextEditingController _priceCtrl;
  late TextEditingController _categoryCtrl;

  bool get isEdit => widget.product != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.product?.name ?? '');
    _brandCtrl = TextEditingController(text: widget.product?.brand ?? '');
    _priceCtrl =
        TextEditingController(text: widget.product?.price.toString() ?? '');
    _categoryCtrl =
        TextEditingController(text: widget.product?.category ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<MakeupViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _input(_nameCtrl, 'Nombre'),
              _input(_brandCtrl, 'Marca'),
              _input(_priceCtrl, 'Precio', keyboard: TextInputType.number),
              _input(_categoryCtrl, 'Categoría'),
              const SizedBox(height: 20),
              ElevatedButton(
                child: Text(isEdit ? 'Actualizar' : 'Guardar'),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final product = MakeupProduct(
                      id: widget.product?.id,
                      name: _nameCtrl.text,
                      brand: _brandCtrl.text,
                      price: double.parse(_priceCtrl.text),
                      category: _categoryCtrl.text,
                    );

                    if (isEdit) {
                      await vm.updateProduct(product); // UPDATE
                    } else {
                      await vm.addProduct(product); // CREATE
                    }

                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(TextEditingController ctrl, String label,
      {TextInputType keyboard = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: keyboard,
        decoration: InputDecoration(labelText: label),
        validator: (v) => v == null || v.isEmpty ? 'Campo requerido' : null,
      ),
    );
  }
}