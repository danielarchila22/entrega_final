import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import 'product_detail_page.dart';
import 'product_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> _all = [];
  List<Product> _filtered = [];
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
    _controller.addListener(_onSearch);
  }

  Future<void> _load() async {
    try {
      final data = await ApiService.getProducts();
      setState(() {
        _all = data;
        _filtered = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: \$e')));
    }
  }

  void _onSearch() {
    final q = _controller.text.toLowerCase();
    setState(() {
      _filtered = _all.where((p) => p.name.toLowerCase().contains(q) || p.category.toLowerCase().contains(q)).toList();
    });
  }

  Future<void> _goToForm([Product? editing]) async {
    final result = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductFormPage(product: editing)));
    if (result == true) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _goToForm(),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Buscar por nombre o categoría',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _load,
                child: ListView.builder(
                  itemCount: _filtered.length,
                  itemBuilder: (context, i) {
                    final p = _filtered[i];
                    return ListTile(
                      title: Text(p.name),
                      subtitle: Text('\${p.category} • \$\${p.price.toStringAsFixed(2)}'),
                      trailing: TextButton(
                        child: const Text('Ver'),
                        onPressed: () async {
                          final deleted = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)));
                          if (deleted == true) await _load();
                        },
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}