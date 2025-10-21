import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/ponto.dart';
import 'package:intl/intl.dart';

class HistoricoPage extends StatefulWidget {
  const HistoricoPage({super.key});

  @override
  State<HistoricoPage> createState() => _HistoricoPageState();
}

class _HistoricoPageState extends State<HistoricoPage> {
  final db = DatabaseHelper();
  List<Ponto> pontos = [];

  @override
  void initState() {
    super.initState();
    carregarPontos();
  }

  Future<void> carregarPontos() async {
    final lista = await db.listarPontos();
    setState(() => pontos = lista);
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Pontos')),
      body: ListView.builder(
        itemCount: pontos.length,
        itemBuilder: (context, index) {
          final p = pontos[index];
          return ListTile(
            leading: Icon(
              p.tipo == 'entrada' ? Icons.login : Icons.logout,
              color: p.tipo == 'entrada' ? Colors.green : Colors.red,
            ),
            title: Text('${p.tipo.toUpperCase()}'),
            subtitle: Text(dateFormat.format(p.dataHora)),
          );
        },
      ),
    );
  }
}
