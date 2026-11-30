import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../data/conteudo.dart';

class TitulosScreen extends StatelessWidget {
  const TitulosScreen({super.key});

  void _compartilharTudo() {
    final linhas = titulos
        .map((t) => '🏆 ${t.competicao}: ${t.quantidade} (${t.anos.join(', ')})')
        .join('\n');
    Share.share('Sala de troféus do Timão:\n\n$linhas\n\n#VaiCorinthians',
        subject: 'Títulos do Corinthians');
  }

  @override
  Widget build(BuildContext context) {
    final total = titulos.fold<int>(0, (s, t) => s + t.quantidade);

    return Scaffold(
      appBar: AppBar(
        title: const Text('TÍTULOS',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 3)),
        actions: [
          IconButton(
            tooltip: 'Compartilhar todos',
            icon: const Icon(Icons.share),
            onPressed: _compartilharTudo,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(Icons.emoji_events, color: Colors.black, size: 40),
                Text('$total',
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 40,
                        fontWeight: FontWeight.w900)),
                const Text('títulos nas principais competições',
                    style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          ...titulos.map((t) => Card(
                color: const Color(0xFF1A1A1A),
                margin: const EdgeInsets.only(bottom: 12),
                clipBehavior: Clip.antiAlias,
                child: _detalhes(context, t),
              )),
        ],
      ),
    );
  }

  Widget _detalhes(BuildContext context, Titulo t) {
    return Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      child: Icon(t.icone),
                    ),
                    title: Text(t.competicao,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        '${t.quantidade} ${t.quantidade == 1 ? 'título' : 'títulos'}',
                        style: const TextStyle(color: Colors.white60)),
                    childrenPadding:
                        const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Fotos: só aparecem ao clicar no nome do título
                      if (t.fotos.isNotEmpty) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: _GaleriaFotos(fotos: t.fotos),
                        ),
                        const SizedBox(height: 12),
                      ],
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: t.anos
                            .map((a) => Chip(
                                  label: Text('$a'),
                                  backgroundColor: Colors.black,
                                  side: const BorderSide(color: Colors.white38),
                                ))
                            .toList(),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          icon: const Icon(Icons.share, size: 18),
                          label: const Text('Compartilhar'),
                          style: TextButton.styleFrom(
                              foregroundColor: Colors.white),
                          onPressed: () => Share.share(
                            'O Corinthians tem ${t.quantidade} ${t.competicao}: ${t.anos.join(', ')} 🏆 #VaiCorinthians',
                          ),
                        ),
                      ),
                    ],
                  ),
                );
  }
}

/// Fotos do título, deslizando para os lados. Toque para ampliar.
class _GaleriaFotos extends StatefulWidget {
  final List<FotoTitulo> fotos;
  const _GaleriaFotos({required this.fotos});

  @override
  State<_GaleriaFotos> createState() => _GaleriaFotosState();
}

class _GaleriaFotosState extends State<_GaleriaFotos> {
  final _ctrl = PageController();
  int _pagina = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fotos = widget.fotos;
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          PageView.builder(
            controller: _ctrl,
            itemCount: fotos.length,
            onPageChanged: (i) => setState(() => _pagina = i),
            itemBuilder: (context, i) => GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => _FotoTelaCheia(foto: fotos[i]),
              )),
              child: Image.asset(
                fotos[i].arquivo,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.broken_image, color: Colors.white38)),
              ),
            ),
          ),
          // Legenda
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 18, 12, 8),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(fotos[_pagina].legenda,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                  if (fotos.length > 1)
                    Row(
                      children: List.generate(
                        fotos.length,
                        (i) => Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(left: 5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == _pagina ? Colors.white : Colors.white38,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Setas (úteis no Chrome, onde não dá para arrastar com o dedo)
          if (fotos.length > 1) ...[
            if (_pagina > 0)
              Positioned(
                left: 4,
                top: 76,
                child: _Seta(
                  icone: Icons.chevron_left,
                  onTap: () => _ctrl.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut),
                ),
              ),
            if (_pagina < fotos.length - 1)
              Positioned(
                right: 4,
                top: 76,
                child: _Seta(
                  icone: Icons.chevron_right,
                  onTap: () => _ctrl.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Seta extends StatelessWidget {
  final IconData icone;
  final VoidCallback onTap;
  const _Seta({required this.icone, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: IconButton(
        icon: Icon(icone, color: Colors.white),
        onPressed: onTap,
      ),
    );
  }
}

class _FotoTelaCheia extends StatelessWidget {
  final FotoTitulo foto;
  const _FotoTelaCheia({required this.foto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(foto.legenda)),
      body: Center(
        child: InteractiveViewer(
          maxScale: 4,
          child: Image.asset(foto.arquivo, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
