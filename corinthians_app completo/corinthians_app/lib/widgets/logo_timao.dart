import 'package:flutter/material.dart';

/// Marca genérica em preto e branco (não é o escudo oficial do clube).
/// Se quiser usar o escudo oficial, coloque a imagem em assets/ e troque aqui.
class LogoTimao extends StatelessWidget {
  final double tamanho;
  const LogoTimao({super.key, this.tamanho = 120});

  @override
  Widget build(BuildContext context) {
    // Se existir assets/escudo.png, usa a imagem; senão, a marca genérica.
    return Image.asset(
      'assets/escudo.png',
      width: tamanho,
      height: tamanho,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => _marcaGenerica(),
    );
  }

  Widget _marcaGenerica() {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: const [BoxShadow(color: Colors.white24, blurRadius: 18)],
      ),
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.black),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shield, color: Colors.white, size: tamanho * 0.38),
            Text(
              'TIMÃO',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
                fontSize: tamanho * 0.12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
