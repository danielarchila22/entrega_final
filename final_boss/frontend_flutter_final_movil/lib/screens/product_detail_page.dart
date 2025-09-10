import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import 'product_form_page.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  Future<void> _delete(BuildContext context) async {
    final ok = await showDialog<bool>(context: context, builder: (c) => AlertDialog(
      title: const Text('Confirmar'),
      content: const Text('¿Eliminar este producto?'),
      actions: [
        TextButton(onPressed: () => Navigator.of(c).pop(false), child: const Text('Cancelar')),
        TextButton(onPressed: () => Navigator.of(c).pop(true), child: const Text('Eliminar')),
      ],
    ));
    if (ok == true) {
      try {
        await ApiService.deleteProduct(product.id);
        Navigator.of(context).pop(true); // signal to refresh
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: \$e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: \${product.id}'),
            const SizedBox(height: 8),
            Text('Nombre: \${product.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Categoría: \${product.category}'),
            const SizedBox(height: 8),
            Text('Precio: \$\${product.price.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            Text('Descripción:\n\\${product.description}'),
            const Spacer(),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    final changed = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductFormPage(product: product)));
                    if (changed == true) Navigator.of(context).pop(true);
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Editar'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _delete(context),
                  icon: const Icon(Icons.delete),
                  label: const Text('Eliminar'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}