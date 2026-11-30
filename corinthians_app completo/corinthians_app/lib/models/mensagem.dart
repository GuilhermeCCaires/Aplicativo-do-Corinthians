class Mensagem {
  final int? id;
  final int usuarioId;
  final String nome;
  final String texto;
  final DateTime data;

  Mensagem({
    this.id,
    required this.usuarioId,
    required this.nome,
    required this.texto,
    required this.data,
  });

  Map<String, dynamic> toMap() => {
        'usuario_id': usuarioId,
        'nome': nome,
        'texto': texto,
        'data': data.millisecondsSinceEpoch,
      };

  factory Mensagem.fromMap(Map<String, dynamic> map) => Mensagem(
        id: map['id'] as int?,
        usuarioId: map['usuario_id'] as int,
        nome: map['nome'] as String,
        texto: map['texto'] as String,
        data: DateTime.fromMillisecondsSinceEpoch(map['data'] as int),
      );
}
