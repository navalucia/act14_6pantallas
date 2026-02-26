import 'package:flutter/material.dart';


// ---------------------------------------------------------
// 4. PERSONALIZAR PRODUCTO (Sabores y Toppings)
// ---------------------------------------------------------
class PersonalizarProducto extends StatelessWidget {
  const PersonalizarProducto({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EBE0),
      appBar: AppBar(backgroundColor: const Color(0xFF4B3621), title: const Text('Sabores y Toppings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('SABORES', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            _buildSaborRow("chocolate"),
            _buildSaborRow("oreo"),
            _buildSaborRow("fresa"),
            _buildSaborRow("natural"),
            const SizedBox(height: 30),
            const Text('TOPPINGS', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            _buildToppingRow("oreo"),
            _buildToppingRow("nuez"),
            _buildToppingRow("chispas"),
            _buildToppingRow("brownie"),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4B3621)),
              onPressed: () => Navigator.pushNamed(context, '/carrito'),
              child: const Text('AGREGAR AL CARRITO', style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSaborRow(String nombre) {
    return ListTile(
      title: Text(nombre),
      trailing: const Icon(Icons.radio_button_off, color: Colors.brown),
    );
  }

  Widget _buildToppingRow(String nombre) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(nombre),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: const Color(0xFFD7CCC8), borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: const [
                Icon(Icons.remove, size: 20),
                SizedBox(width: 15),
                Icon(Icons.add, size: 20),
              ],
            ),
          )
        ],
      ),
    );
  }
}