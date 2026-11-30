import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/mensagem.dart';
import '../models/usuario.dart';

/// Acesso ao banco de dados local SQLite.
class DbHelper {
  DbHelper._();
  static final DbHelper instance = DbHelper._();

  static Database? _db;

  Future<Database> get database async {
    _db ??= await _abrir();
    return _db!;
  }

  Future<Database> _abrir() async {
    // No navegador basta o nome do arquivo; no celular usamos a pasta padrão.
    final caminho = kIsWeb
        ? 'corinthians.db'
        : join(await getDatabasesPath(), 'corinthians.db');
    return openDatabase(
      caminho,
      version: 2,
      // Quem já tinha o banco da versão 1 ganha a tabela do chat aqui.
      onUpgrade: (db, antiga, nova) async {
        if (antiga < 2) await _criarTabelaMensagens(db);
      },
      onCreate: (db, version) async {
        await _criarTabelaMensagens(db);
        await db.execute('''
          CREATE TABLE usuarios (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            senha TEXT NOT NULL,
            is_admin INTEGER NOT NULL DEFAULT 0
          )
        ''');
        // Administrador padrão
        await db.insert('usuarios', {
          'nome': 'Administrador',
          'email': 'admin@corinthians.com',
          'senha': 'admin123',
          'is_admin': 1,
        });
      },
    );
  }

  /// Retorna o usuário se e-mail e senha conferem; senão, null.
  Future<Usuario?> login(String email, String senha) async {
    final db = await database;
    final res = await db.query(
      'usuarios',
      where: 'email = ? AND senha = ?',
      whereArgs: [email.trim().toLowerCase(), senha],
      limit: 1,
    );
    return res.isEmpty ? null : Usuario.fromMap(res.first);
  }

  /// Insere um usuário. Retorna false se o e-mail já existir.
  Future<bool> inserir(Usuario u) async {
    final db = await database;
    try {
      final mapa = u.toMap()
        ..remove('id')
        ..['email'] = u.email.trim().toLowerCase();
      await db.insert('usuarios', mapa,
          conflictAlgorithm: ConflictAlgorithm.abort);
      return true;
    } on DatabaseException {
      return false;
    }
  }

  /// Lista apenas os usuários comuns (não administradores).
  Future<List<Usuario>> listarUsuarios() async {
    final db = await database;
    final res = await db.query('usuarios',
        where: 'is_admin = 0', orderBy: 'nome COLLATE NOCASE');
    return res.map(Usuario.fromMap).toList();
  }

  Future<void> excluir(int id) async {
    final db = await database;
    await db.delete('usuarios', where: 'id = ? AND is_admin = 0', whereArgs: [id]);
  }

  // ------------------------------------------------------------------
  // CHAT
  // ------------------------------------------------------------------
  static Future<void> _criarTabelaMensagens(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS mensagens (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuario_id INTEGER NOT NULL,
        nome TEXT NOT NULL,
        texto TEXT NOT NULL,
        data INTEGER NOT NULL
      )
    ''');
  }

  Future<void> enviarMensagem(Mensagem m) async {
    final db = await database;
    await db.insert('mensagens', m.toMap());
  }

  /// Últimas [limite] mensagens, da mais antiga para a mais nova.
  Future<List<Mensagem>> listarMensagens({int limite = 200}) async {
    final db = await database;
    final res = await db.query('mensagens', orderBy: 'id DESC', limit: limite);
    return res.map(Mensagem.fromMap).toList().reversed.toList();
  }

  Future<void> excluirMensagem(int id) async {
    final db = await database;
    await db.delete('mensagens', where: 'id = ?', whereArgs: [id]);
  }
}
