import 'package:flutter/material.dart';

import '../models/usuario.dart';
import '../widgets/logo_timao.dart';
import 'chat_screen.dart';
import 'historia_screen.dart';
import 'login_screen.dart';
import 'titulos_screen.dart';

class HomeScreen extends StatelessWidget {
  final Usuario usuario;
  const HomeScreen({super.key, required this.usuario});

  void _sair(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primeiroNome = usuario.nome.split(' ').first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MENU',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 3)),
        actions: [
          IconButton(
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
            onPressed: () => _sair(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          // Limita a largura para o menu não ficar gigante no Chrome.
          child: Center(
           child: ConstrainedBox(
           constraints: const BoxConstraints(maxWidth: 480),
           child: Column(
            children: [
              const LogoTimao(tamanho: 100),
              const SizedBox(height: 16),
              Text('Olá, $primeiroNome!',
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('Escolha uma opção',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 32),
              Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: MenuIcone(
                        icone: Icons.menu_book_rounded,
                        titulo: 'HISTÓRIA',
                        subtitulo: 'Desde 1910',
                        onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const HistoriaScreen())),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: MenuIcone(
                        icone: Icons.emoji_events_rounded,
                        titulo: 'TÍTULOS',
                        subtitulo: 'Sala de troféus',
                        onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const TitulosScreen())),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 16),
              // Aba do chat
              ChatBotao(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => ChatScreen(usuario: usuario))),
              ),
            ],
          ),
          ),
          ),
        ),
      ),
    );
  }
}

/// Cartão quadrado com ícone grande, usado no menu.
class MenuIcone extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const MenuIcone({
    super.key,
    required this.icone,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.85,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icone, size: 64, color: Colors.black),
                const SizedBox(height: 12),
                Text(titulo,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        letterSpacing: 1.5)),
                const SizedBox(height: 4),
                Text(subtitulo,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Botão largo que leva ao chat entre os usuários.
class ChatBotao extends StatelessWidget {
  final VoidCallback onTap;
  const ChatBotao({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Colors.white, width: 2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Row(
            children: [
              Icon(Icons.forum_rounded, size: 44, color: Colors.white),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('CHAT DA FIEL',
                        style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            letterSpacing: 1.5)),
                    SizedBox(height: 2),
                    Text('Converse com outros torcedores',
                        style: TextStyle(color: Colors.white60)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
