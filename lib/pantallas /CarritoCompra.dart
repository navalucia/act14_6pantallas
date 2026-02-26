import 'package:flutter/material.dart';

// ---------------------------------------------------------
// 5. CARRITO COMPRA
// ---------------------------------------------------------
class CarritoCompra extends StatelessWidget {
  const CarritoCompra({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EBE0),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: const Text('Carrito de compra', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Información de entrega', style: TextStyle(fontWeight: FontWeight.bold)),
                Row(children: const [Icon(Icons.directions_car), SizedBox(width: 10), Icon(Icons.person)]),
            ]),
            const SizedBox(height: 10),
            const Align(alignment: Alignment.centerLeft, child: Text('Coffee Cat Tecnológico')),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
              child: Column(children: const [
                  Text('Tiempo de llegada aproximadamente'),
                  TextField(decoration: InputDecoration(hintText: '5 min', fillColor: Colors.white, filled: true)),
              ]),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFD7CCC8), borderRadius: BorderRadius.circular(15)),
              child: Column(children: [
                  const Text('Total a pagar: \$50.00', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  SizedBox(width: double.infinity, child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4B3621)),
                      onPressed: () => Navigator.pushNamed(context, '/tarjeta'),
                      child: const Text('PAGAR', style: TextStyle(color: Colors.white)),
                  ))
              ]),
            ),
          ],
        ),
      ),
    );
  }
}