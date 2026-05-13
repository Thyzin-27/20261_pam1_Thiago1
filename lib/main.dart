import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 89, 33, 243)),
        useMaterial3: true,
      ),
      home: const PaginaPrincipal(),
    );
  }
}

class PaginaPrincipal extends StatelessWidget {
  const PaginaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior
      appBar: AppBar(
        title: const Text('Etec Adolpho Berezin'),
        backgroundColor: const Color.fromARGB(255, 82, 192, 255),
      ),

      // Menu lateral esquerdo
      drawer: const Drawer(
        child: Center(
          child: Text(
            'Menu Lateral Esquerdo',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),

      // Menu lateral direito
      endDrawer: const Drawer(
        child: Center(
          child: Text(
            'Menu Lateral Direito',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),

      // Conteúdo principal
      body: const Center(
        child: Text(
          'Desenvolvimento mobile com Flutter',
          style: TextStyle(
            fontSize: 18,
            color: Colors.blueGrey,
          ),
        ),
      ),

      // Botão flutuante
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      // Menu inferior
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Negócios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}