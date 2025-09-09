import 'package:flutter/material.dart';
import 'practica3.dart';
import 'practica4.dart';
import 'RegistroScreen.dart';
import 'rps_game.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prácticas Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prácticas Flutter')),
      drawer: const AppDrawer(),
      body: Container(), // Cuerpo vacío, solo tendremos el drawer
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menú de Prácticas',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.looks_one),
            title: const Text('Práctica 1'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Practica3()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.looks_two),
            title: const Text('Práctica 2'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Practica4()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.looks_3),
            title: const Text('Práctica 3 - Registro'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RegistroScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.sports_esports),
            title: const Text('Juego: Piedra, Papel o Tijera'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RPSGame()),
              );
            },
          ),
        ],
      ),
    );
  }
}
