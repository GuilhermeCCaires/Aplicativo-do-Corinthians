import 'dart:async';

import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../models/mensagem.dart';
import '../models/usuario.dart';

/// Chat em grupo entre os usuários do app ("Arquibancada da Fiel").
/// As mensagens ficam no banco SQLite local. A tela consulta o banco a cada
/// 2 segundos, então duas janelas do Chrome abertas no mesmo endereço
/// (localhost:8080) conversam entre si em tempo quase real.
class ChatScreen extends StatefulWidget {
  final Usuario usuario;
  const ChatScreen({super.key, required this.usuario});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _textoCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  final _foco = FocusNode();
  List<Mensagem> _mensagens = [];
  bool _carregando = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _carregar(rolar: true);
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _carregar());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _textoCtrl.dispose();
    _scrollCtrl.dispose();
    _foco.dispose();
    super.dispose();
  }

  Future<void> _carregar({bool rolar = false}) async {
    final lista = await DbHelper.instance.listarMensagens();
    if (!mounted) return;

    final mudou = lista.length != _mensagens.length ||
        (lista.isNotEmpty && lista.last.id != _mensagens.last.id);
    if (!mudou && !_carregando) return;

    // Só rola sozinho se o usuário já estava perto do fim da conversa.
    final pertoDoFim = !_scrollCtrl.hasClients ||
        _scrollCtrl.position.maxScrollExtent - _scrollCtrl.offset < 120;

    setState(() {
      _mensagens = lista;
      _carregando = false;
    });
    if (rolar || pertoDoFim) _rolarParaFim();
  }

  void _rolarParaFim() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _enviar() async {
    final texto = _textoCtrl.text.trim();
    if (texto.isEmpty) return;
    _textoCtrl.clear();
    _foco.requestFocus();

    await DbHelper.instance.enviarMensagem(Mensagem(
      usuarioId: widget.usuario.id!,
      nome: widget.usuario.nome,
      texto: texto,
      data: DateTime.now(),
    ));
    await _carregar(rolar: true);
  }

  /// O autor pode apagar a própria mensagem; o administrador pode apagar
  /// qualquer uma (moderação).
  Future<void> _opcoes(Mensagem m) async {
    final podeApagar =
        widget.usuario.isAdmin || m.usuarioId == widget.usuario.id;
    if (!podeApagar) return;

    final apagar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text('Apagar mensagem'),
        content: Text('"${m.texto}"'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Apagar', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (apagar == true) {
      await DbHelper.instance.excluirMensagem(m.id!);
      _carregar();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          children: [
            Text('CHAT DA FIEL',
                style:
                    TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
            Text('Conversa entre os torcedores do app',
                style: TextStyle(fontSize: 12, color: Colors.white60)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(child: _lista()),
          _campoTexto(),
        ],
      ),
    );
  }

  Widget _lista() {
    if (_carregando) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_mensagens.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.forum_outlined, size: 64, color: Colors.white38),
            SizedBox(height: 8),
            Text('Nenhuma mensagem ainda.\nMande a primeira! 🖤🤍',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54)),
          ],
        ),
      );
    }
    return ListView.builder(
      controller: _scrollCtrl,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      itemCount: _mensagens.length,
      itemBuilder: (context, i) {
        final m = _mensagens[i];
        final anterior = i > 0 ? _mensagens[i - 1] : null;
        final novoDia = anterior == null || !_mesmoDia(anterior.data, m.data);
        // Não repete o nome em mensagens seguidas da mesma pessoa.
        final mostrarNome = novoDia || anterior.usuarioId != m.usuarioId;
        return Column(
          children: [
            if (novoDia) _separadorDia(m.data),
            _Balao(
              mensagem: m,
              minha: m.usuarioId == widget.usuario.id,
              mostrarNome: mostrarNome,
              onLongPress: () => _opcoes(m),
            ),
          ],
        );
      },
    );
  }

  Widget _separadorDia(DateTime d) {
    final hoje = DateTime.now();
    final ontem = hoje.subtract(const Duration(days: 1));
    final texto = _mesmoDia(d, hoje)
        ? 'Hoje'
        : _mesmoDia(d, ontem)
            ? 'Ontem'
            : '${_2(d.day)}/${_2(d.month)}/${d.year}';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(texto,
            style: const TextStyle(fontSize: 12, color: Colors.white70)),
      ),
    );
  }

  Widget _campoTexto() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        decoration: const BoxDecoration(
          color: Color(0xFF111111),
          border: Border(top: BorderSide(color: Colors.white12)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textoCtrl,
                focusNode: _foco,
                autofocus: true,
                minLines: 1,
                maxLines: 4,
                maxLength: 500,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _enviar(),
                decoration: const InputDecoration(
                  hintText: 'Digite sua mensagem...',
                  counterText: '',
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: 'Enviar',
              onPressed: _enviar,
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}

class _Balao extends StatelessWidget {
  final Mensagem mensagem;
  final bool minha;
  final bool mostrarNome;
  final VoidCallback onLongPress;

  const _Balao({
    required this.mensagem,
    required this.minha,
    required this.mostrarNome,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final hora = '${_2(mensagem.data.hour)}:${_2(mensagem.data.minute)}';
    final corFundo = minha ? Colors.white : const Color(0xFF242424);
    final corTexto = minha ? Colors.black : Colors.white;

    return Align(
      alignment: minha ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: onLongPress,
        onSecondaryTap: onLongPress, // botão direito do mouse no Chrome
        child: Container(
          constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75),
          margin: EdgeInsets.only(top: mostrarNome ? 8 : 2),
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
          decoration: BoxDecoration(
            color: corFundo,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(14),
              topRight: const Radius.circular(14),
              bottomLeft: Radius.circular(minha ? 14 : 2),
              bottomRight: Radius.circular(minha ? 2 : 14),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (mostrarNome && !minha)
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(mensagem.nome,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.white70)),
                ),
              Text(mensagem.texto,
                  style: TextStyle(color: corTexto, fontSize: 15)),
              const SizedBox(height: 2),
              Align(
                alignment: Alignment.centerRight,
                widthFactor: 1,
                child: Text(hora,
                    style: TextStyle(
                        fontSize: 11,
                        color: minha ? Colors.black45 : Colors.white38)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

bool _mesmoDia(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

String _2(int n) => n.toString().padLeft(2, '0');
