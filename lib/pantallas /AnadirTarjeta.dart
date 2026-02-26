import 'package:flutter/material.dart';

// ---------------------------------------------------------
// 6. AÑADIR TARJETA
// ---------------------------------------------------------
class AnadirTarjeta extends StatelessWidget {
  const AnadirTarjeta({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EBE0),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: const Text('añadir tarjeta', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('datos de la tarjeta', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            _buildField("titular de la tarjeta"),
            _buildField("tarjeta"),
            _buildField("vencimiento (MM/AA)"),
            const SizedBox(height: 20),
            Row(children: [
                Container(width: 20, height: 20, decoration: BoxDecoration(border: Border.all(color: Colors.black))),
                const SizedBox(width: 10),
                const Text('acepto terminos y condiciones'),
            ]),
            const Spacer(),
            SizedBox(width: double.infinity, child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFBDBDBD), padding: const EdgeInsets.symmetric(vertical: 15)),
                onPressed: () {},
                child: const Text('guardar tarjeta', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(color: const Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(5)),
            child: const TextField(decoration: InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 10))),
          ),
        ],
      ),
    );
  }
}

// Widget de apoyo para el menú
class TarjetaItem extends StatelessWidget {
  final String titulo;
  final String imageUrl;
  const TarjetaItem({super.key, required this.titulo, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/detalle'),
        child: Card(
          color: const Color(0xFFD7CCC8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          margin: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                child: Image.network(imageUrl, height: 120, width: double.infinity, fit: BoxFit.cover),
              ),
              Padding(padding: const EdgeInsets.all(10), child: Text(titulo, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
        ),
      ),
    );
  }
}