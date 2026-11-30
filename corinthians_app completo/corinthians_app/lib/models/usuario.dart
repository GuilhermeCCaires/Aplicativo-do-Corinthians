class Usuario {
  final int? id;
  final String nome;
  final String email;
  final String senha;
  final bool isAdmin;

  Usuario({
    this.id,
    required this.nome,
    required this.email,
    required this.senha,
    this.isAdmin = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'nome': nome,
        'email': email,
        'senha': senha,
        'is_admin': isAdmin ? 1 : 0,
      };

  factory Usuario.fromMap(Map<String, dynamic> map) => Usuario(
        id: map['id'] as int?,
        nome: map['nome'] as String,
        email: map['email'] as String,
        senha: map['senha'] as String,
        isAdmin: (map['is_admin'] as int) == 1,
      );
}
