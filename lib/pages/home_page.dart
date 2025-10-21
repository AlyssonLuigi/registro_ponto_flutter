import 'package:flutter/material.dart';
import 'registro_page.dart';
import 'historico_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Ponto')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.login),
              label: const Text('Registrar Entrada'),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => RegistroPage(tipo: 'entrada')));
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text('Registrar Saída'),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => RegistroPage(tipo: 'saida')));
              },
            ),
            const SizedBox(height: 32),
            TextButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const HistoricoPage()));
              },
              child: const Text('Ver Histórico'),
            ),
          ],
        ),
      ),
    );
  }
}
