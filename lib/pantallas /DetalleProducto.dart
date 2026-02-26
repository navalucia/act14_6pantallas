import 'package:flutter/material.dart';


// ---------------------------------------------------------
// 3. DETALLE PRODUCTO
// ---------------------------------------------------------
class DetalleProducto extends StatelessWidget {
  const DetalleProducto({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EBE0),
      appBar: AppBar(backgroundColor: const Color(0xFF4B3621), iconTheme: const IconThemeData(color: Colors.white)),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text('HELADOS', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network('https://images.unsplash.com/photo-1563805042-7684c019e1cb?q=80&w=600', height: 180, fit: BoxFit.cover),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(25.0),
            child: Text(
              'Helados: tres antojos, sundae de la casa, affogato con espresso y vilatto de yogurt',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Color(0xFF8D6E63), height: 1.5),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(color: const Color(0xFFD7CCC8), borderRadius: BorderRadius.circular(15)),
            child: Column(
              children: const [
                ListTile(title: Text('Sundae de la casa'), trailing: Icon(Icons.radio_button_off)),
                Divider(color: Colors.white),
                ListTile(title: Text('Affogato con espresso'), trailing: Icon(Icons.radio_button_off)),
                Divider(color: Colors.white),
                ListTile(title: Text('Vilatto de yogurt'), trailing: Icon(Icons.radio_button_off)),
              ],
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.add_circle, size: 60, color: Color(0xFF4B3621)),
            onPressed: () => Navigator.pushNamed(context, '/personalizar'),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
