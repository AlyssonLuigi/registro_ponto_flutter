import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/ponto.dart';
import 'package:intl/intl.dart';

class RegistroPage extends StatefulWidget {
  final String tipo;
  const RegistroPage({super.key, required this.tipo});

  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final db = DatabaseHelper();

  Future<void> registrar() async {
    final ponto = Ponto(dataHora: DateTime.now(), tipo: widget.tipo);
    await db.inserirPonto(ponto);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ponto de ${widget.tipo} registrado!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final agora = DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now());
    return Scaffold(
      appBar: AppBar(title: Text('Registrar ${widget.tipo}')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Data e hora: $agora'),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.check_circle),
              label: const Text('Confirmar Registro'),
              onPressed: registrar,
            ),
          ],
        ),
      ),
    );
  }
}
