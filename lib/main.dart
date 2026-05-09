import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    // O MaterialApp é o ponto de partida obrigatório para apps Material
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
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
    // O Scaffold agora está corretamente envolvido pelo MaterialApp
    return Scaffold(
      appBar: AppBar(
        title: const Text('Etec Adolpho Berezin'),
        backgroundColor: const Color.fromARGB(255, 149, 170, 230),
      ),
      drawer: const Drawer(
        child: Center(child: Text('Menu Lateral')),
      ),
      body: const Center(
        child: Text('Desenvolvimento mobile com flutter',
         style: TextStyle (
          fontSize:12,
          color: Color.fromARGB(255, 123, 96, 139), 
         ), )
      
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Negócios'),
        ],
      ),
    );
  }
}