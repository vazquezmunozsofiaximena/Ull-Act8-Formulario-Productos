import 'package:flutter/material.dart';
import 'diccionarioproducto.dart';

class VerProductosScreen extends StatefulWidget {
  const VerProductosScreen({super.key});

  @override
  State<VerProductosScreen> createState() => _VerProductosScreenState();
}

class _VerProductosScreenState extends State<VerProductosScreen> {
  @override
  Widget build(BuildContext context) {
    // Obtenemos los productos del diccionario global como una lista
    final productos = datosproducto.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Productos'),
      ),
      body: productos.isEmpty
          ? const Center(
              child: Text(
                'No hay productos registrados aún.',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final producto = productos[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: Color(0xFFC8A2C8), width: 1), // Borde lila
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFFFD1DC), // Rosa pastel
                      foregroundColor: Colors.black,
                      radius: 25,
                      child: Text(
                        '${producto.id}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(
                      producto.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Precio: \$${producto.precio.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.black87),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Stock: ${producto.stock} unidades',
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Color(0xFFC8A2C8)),
                  ),
                );
              },
            ),
    );
  }
}
