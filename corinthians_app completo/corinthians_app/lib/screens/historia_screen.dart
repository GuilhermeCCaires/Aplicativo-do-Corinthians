import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../data/conteudo.dart';

class HistoriaScreen extends StatelessWidget {
  const HistoriaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HISTÓRIA',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 3)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: historia.length,
        itemBuilder: (context, i) {
          final m = historia[i];
          final ultimo = i == historia.length - 1;
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Linha do tempo
                SizedBox(
                  width: 64,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(m.ano,
                            style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ),
                      if (!ultimo)
                        Expanded(
                          child: Container(width: 2, color: Colors.white24),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    color: const Color(0xFF1A1A1A),
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 4, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(m.titulo,
                                    style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold)),
                              ),
                              IconButton(
                                tooltip: 'Compartilhar',
                                icon: const Icon(Icons.share, size: 20),
                                onPressed: () => Share.share(
                                  '${m.ano} – ${m.titulo}\n\n${m.texto}\n\n#VaiCorinthians',
                                  subject: 'História do Corinthians',
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Text(m.texto,
                                style: const TextStyle(
                                    color: Colors.white70, height: 1.4)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
