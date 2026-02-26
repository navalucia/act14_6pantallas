import 'package:flutter/material.dart';
import 'package:myapp/pantallas%20/AnadirTarjeta.dart';
import 'package:myapp/pantallas%20/Bienvenida.dart';
import 'package:myapp/pantallas%20/CarritoCompra.dart';
import 'package:myapp/pantallas%20/DetalleProducto.dart';
import 'package:myapp/pantallas%20/MenuPrincipal.dart';
import 'package:myapp/pantallas%20/PersonalizarProducto.dart';

void main() {
  runApp(const AppCafeteria());
}

class AppCafeteria extends StatelessWidget {
  const AppCafeteria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Cat App',
      initialRoute: '/',
      routes: {
        '/': (context) => const Bienvenida(),
        '/menu': (context) => const MenuPrincipal(),
        '/detalle': (context) => const DetalleProducto(),
        '/personalizar': (context) => const PersonalizarProducto(),
        '/carrito': (context) => const CarritoCompra(),
        '/tarjeta': (context) => const AnadirTarjeta(),
      },
    );
  }
}







