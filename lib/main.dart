import 'package:flutter/material.dart';

void main() {
  runApp(const FacilitaApp());
}

class FacilitaApp extends StatelessWidget {
  const FacilitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FACILITA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const Inicio(),
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  final List<String> ferramentas = const [
    'Calculadora',
    'Dividir conta',
    'Combustível',
    'Minha memória',
    'Veículos',
    'Agenda',
    'Tarefas',
    'Despesas',
    'Empréstimos',
    'Esportes',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FACILITA'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Sua vida mais fácil!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          for (final ferramenta in ferramentas)
            Card(
              child: ListTile(
                leading: const Icon(Icons.apps),
                title: Text(ferramenta),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            ),
        ],
      ),
    );
  }
}
