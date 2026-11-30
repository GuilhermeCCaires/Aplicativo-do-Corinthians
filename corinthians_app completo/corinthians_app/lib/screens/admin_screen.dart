import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/usuario.dart';
import 'cadastro_screen.dart';
import 'chat_screen.dart';
import 'historia_screen.dart';
import 'login_screen.dart';
import 'titulos_screen.dart';

class AdminScreen extends StatefulWidget {
  final Usuario admin;
  const AdminScreen({super.key, required this.admin});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  List<Usuario> _usuarios = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await DbHelper.instance.listarUsuarios();
    if (!mounted) return;
    setState(() {
      _usuarios = lista;
      _carregando = false;
    });
  }

  Future<void> _incluir() async {
    final salvou = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const CadastroScreen(peloAdmin: true)),
    );
    if (salvou == true) _carregar();
  }

  Future<bool> _confirmarExclusao(Usuario u) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Excluir usuário'),
        content: Text('Deseja realmente excluir "${u.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _excluir(Usuario u) async {
    await DbHelper.instance.excluir(u.id!);
    if (!mounted) return;
    setState(() => _usuarios.removeWhere((x) => x.id == u.id));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${u.nome} foi excluído.')),
    );
  }

  void _sair() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ADMINISTRADOR',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
        actions: [
          IconButton(
            tooltip: 'História',
            icon: const Icon(Icons.menu_book_rounded),
            onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HistoriaScreen())),
          ),
          IconButton(
            tooltip: 'Títulos',
            icon: const Icon(Icons.emoji_events_rounded),
            onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const TitulosScreen())),
          ),
          IconButton(
            tooltip: 'Chat',
            icon: const Icon(Icons.forum_rounded),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => ChatScreen(usuario: widget.admin))),
          ),
          IconButton(
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
            onPressed: _sair,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _incluir,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        icon: const Icon(Icons.person_add),
        label: const Text('Incluir'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Usuários cadastrados (${_usuarios.length})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: _corpo()),
        ],
      ),
    );
  }

  Widget _corpo() {
    if (_carregando) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_usuarios.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.group_off, size: 64, color: Colors.white38),
            SizedBox(height: 8),
            Text('Nenhum usuário cadastrado',
                style: TextStyle(color: Colors.white54)),
          ],
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _carregar,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
        itemCount: _usuarios.length,
        itemBuilder: (context, i) {
          final u = _usuarios[i];
          return Dismissible(
            key: ValueKey(u.id),
            direction: DismissDirection.endToStart,
            confirmDismiss: (_) => _confirmarExclusao(u),
            onDismissed: (_) => _excluir(u),
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.red.shade700,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Card(
              color: const Color(0xFF1A1A1A),
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  child: Text(u.nome[0].toUpperCase(),
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                title: Text(u.nome),
                subtitle: Text(u.email,
                    style: const TextStyle(color: Colors.white60)),
                trailing: IconButton(
                  tooltip: 'Excluir',
                  icon: const Icon(Icons.delete_outline,
                      color: Colors.redAccent),
                  onPressed: () async {
                    if (await _confirmarExclusao(u)) _excluir(u);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
