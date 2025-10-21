class Ponto {
  final int? id;
  final DateTime dataHora;
  final String tipo; // 'entrada' ou 'saida'

  Ponto({this.id, required this.dataHora, required this.tipo});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'dataHora': dataHora.toIso8601String(),
      'tipo': tipo,
    };
  }

  factory Ponto.fromMap(Map<String, dynamic> map) {
    return Ponto(
      id: map['id'],
      dataHora: DateTime.parse(map['dataHora']),
      tipo: map['tipo'],
    );
  }
}
