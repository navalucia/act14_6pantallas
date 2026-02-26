// ignore: file_names
import 'package:flutter/material.dart';
import 'package:myapp/pantallas%20/AnadirTarjeta.dart';

// ---------------------------------------------------------
// 2. MENÚ PRINCIPAL
// ---------------------------------------------------------
class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEBE9),
      appBar: AppBar(
        title: const Text('MENÚ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF4E342E),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(children: const [
              TarjetaItem(titulo: 'Bebidas Calientes', imageUrl: 'https://cdn.agenciasinc.es/var/ezwebin_site/storage/images/_aliases/img_1col/noticias/las-bebidas-muy-calientes-probable-causa-de-cancer-segun-la-oms/5720899-1-esl-MX/Las-bebidas-muy-calientes-probable-causa-de-cancer-segun-la-OMS.jpg'),
              TarjetaItem(titulo: 'Bebidas Frías', imageUrl: 'https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_frias.jpg'),
            ]),
            Row(children: const [
              TarjetaItem(titulo: 'Alimentos', imageUrl: 'https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/alimentos.jpg'),
              TarjetaItem(titulo: 'Repostería', imageUrl: 'https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/reposteria.jpg'),
            ]),
            Row(children: [
              const TarjetaItem(titulo: 'Accesorios', imageUrl: 'https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/accesrorios.jpg'),
              Expanded(child: Container()),
            ]),
          ],
        ),
      ),
    );
  }
}
