import 'package:flutter/material.dart';

class PantallaProyectos extends StatelessWidget {
  const PantallaProyectos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Azul celeste muy claro
      appBar: AppBar(
        title: const Text('Planes de Abasto'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [Icon(Icons.menu), SizedBox(width: 10)],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Text("BÁSICOS", style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text("OFERTAS", style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text("TODOS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, decoration: TextDecoration.underline)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _tarjetaTricolor(context, "SURTIDO SEMANAL", "60%", "\$1,200", true),
                const SizedBox(height: 20),
                _tarjetaTricolor(context, "PRODUCTOS FRESCOS", "90%", "\$800", false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaTricolor(BuildContext context, String titulo, String porcentaje, String meta, bool goToDetail) {
    return GestureDetector(
      onTap: goToDetail ? () => Navigator.pushNamed(context, '/detalle') : null,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                gradient: LinearGradient(
                  colors: [Colors.pinkAccent, Colors.yellow, Colors.teal],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Icon(Icons.inventory_2, size: 60, color: Colors.white),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Icon(Icons.add_shopping_cart, color: Colors.black, size: 25),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: double.parse(porcentaje.replaceAll('%', '')) / 100,
                    backgroundColor: Colors.grey[200],
                    color: Colors.black,
                    minHeight: 8,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Disponibilidad: $porcentaje", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(meta, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}