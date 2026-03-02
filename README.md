# myapp



<img width="377" height="588" alt="a1" src="https://github.com/user-attachments/assets/e7c11707-3040-4c68-9975-8df6d1e974af" />
<img width="378" height="573" alt="a2" src="https://github.com/user-attachments/assets/d4393a66-f14b-4636-8d9a-b3d1af6d4584" />
<img width="395" height="591" alt="a3" src="https://github.com/user-attachments/assets/8683c7fd-41ab-4f7f-a9df-d4819f269003" />
<img width="1132" height="492" alt="w1" src="https://github.com/user-attachments/assets/23046f81-bcb7-4c50-bb21-4531d78bb7e3" />
<img width="1244" height="495" alt="w3" src="https://github.com/user-attachments/assets/5aafb0a7-bfde-4b1f-9456-1541177eddd0" />
<img width="1211" height="582" alt="w4" src="https://github.com/user-attachments/assets/7482efa6-f716-4a63-94ef-9865bd31a05e" />


A new Flutter project.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crowdfunding App',
      debugShowCheckedModeBanner: false,
      // 1. Definimos la ruta inicial
      initialRoute: '/',
      // 2. Definimos el mapa de rutas nombradas
      routes: {
        '/': (context) => const PantallaInicio(),
        '/proyectos': (context) => const PantallaProyectos(),
        '/detalle': (context) => const PantallaDetalle(),
      },
    );
  }
}

// --- PANTALLA 1: INICIO (Izquierda en la imagen) ---
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text('CROWDFUNDING', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('HELP PROJECTS'),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/proyectos'),
              child: const Text('SIGN UP OR LOG IN'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PANTALLA 2: LISTA DE PROYECTOS (Centro en la imagen) ---
class PantallaProyectos extends StatelessWidget {
  const PantallaProyectos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Projects')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tarjetaProyecto(context, "Creative Project 1", "50%"),
          const SizedBox(height: 10),
          _tarjetaProyecto(context, "Creative Project 2", "85%"),
        ],
      ),
    );
  }

  Widget _tarjetaProyecto(BuildContext context, String titulo, String progreso) {
    return Card(
      color: Colors.blue[50],
      child: ListTile(
        leading: const Icon(Icons.lightbulb_outline),
        title: Text(titulo),
        subtitle: Text('Progreso: $progreso'),
        trailing: const Icon(Icons.play_circle_fill),
        onTap: () => Navigator.pushNamed(context, '/detalle'),
      ),
    );
  }
}

// --- PANTALLA 3: DETALLE (Derecha en la imagen) ---
class PantallaDetalle extends StatelessWidget {
  const PantallaDetalle({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Creative Project')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              color: Colors.blue[100],
              child: const Center(child: Icon(Icons.play_arrow, size: 50)),
            ),
            const SizedBox(height: 20),
            const Text('Descripción del proyecto...', style: TextStyle(fontSize: 16)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, side: const BorderSide(color: Colors.black)),
                onPressed: () => Navigator.pop(context),
                child: const Text('SUPPORT THE PROJECT', style: TextStyle(color: Colors.black)),
              ),
            ),
          ],
        ),
      ),
    );
  }
} a este codigo agregale el logo que viene en este codigo 
import 'package:flutter/material.dart';

// --- PÁGINA 1: LOGO CON ASA ---
class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/page2'),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 4),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 40),
                    width: 180,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: const LinearGradient(
                        colors: [Colors.pinkAccent, Colors.yellow, Colors.teal],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: Colors.black45, width: 2),
                    ),
                    child: const Icon(Icons.mouse, size: 70, color: Colors.blueGrey),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text("ABARROTES DSM", 
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_cart, color: Colors.grey, size: 35),
                  const SizedBox(width: 15),
                  _dot(Colors.orange), _dot(Colors.orange), _dot(Colors.orange),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot(Color color) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 4),
    width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}









## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
