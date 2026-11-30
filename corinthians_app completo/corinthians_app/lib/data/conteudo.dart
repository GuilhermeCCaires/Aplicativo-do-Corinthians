import 'package:flutter/material.dart';

// ------------------------------------------------------------------
// HISTÓRIA
// ------------------------------------------------------------------
class MarcoHistorico {
  final String ano;
  final String titulo;
  final String texto;
  const MarcoHistorico(this.ano, this.titulo, this.texto);
}

const _t = 'assets/titulos';

const List<MarcoHistorico> historia = [
  MarcoHistorico('1910', 'A fundação',
      'Em 1º de setembro de 1910, um grupo de operários do bairro do Bom Retiro, em São Paulo, fundou o Sport Club Corinthians Paulista. O nome foi inspirado no Corinthian-Casuals, time inglês que excursionava pelo Brasil. Miguel Battaglia foi o primeiro presidente.'),
  MarcoHistorico('1914', 'Primeiro título',
      'Apenas quatro anos após a fundação, o Corinthians conquistou seu primeiro Campeonato Paulista, de forma invicta.'),
  MarcoHistorico('1954', 'Campeão do IV Centenário',
      'O Timão venceu o Paulista de 1954, ano em que a cidade de São Paulo comemorava 400 anos. Começaria então um longo jejum de títulos.'),
  MarcoHistorico('1977', 'O fim do jejum',
      'Em 13 de outubro de 1977, o gol de Basílio contra a Ponte Preta encerrou quase 23 anos sem títulos e consagrou de vez a paixão da Fiel.'),
  MarcoHistorico('1982', 'Democracia Corinthiana',
      'Liderado por jogadores como Sócrates, Casagrande e Wladimir, o elenco passou a decidir em votação as questões do dia a dia do clube, em pleno regime militar. O time foi bicampeão paulista em 1982 e 1983.'),
  MarcoHistorico('1990', 'Primeiro Brasileirão',
      'O Corinthians conquistou seu primeiro Campeonato Brasileiro ao vencer o São Paulo na final.'),
  MarcoHistorico('2000', 'Campeão do Mundo',
      'No Maracanã, o Timão venceu o Vasco nos pênaltis e se tornou o primeiro campeão do Mundial de Clubes da FIFA.'),
  MarcoHistorico('2008', 'A volta por cima',
      'Após o rebaixamento em 2007, o clube venceu a Série B em 2008 e voltou à elite, iniciando um novo ciclo vitorioso.'),
  MarcoHistorico('2012', 'O ano mágico',
      'Conquista invicta da Copa Libertadores sobre o Boca Juniors e, em dezembro, o bicampeonato mundial ao vencer o Chelsea por 1 a 0 em Yokohama, gol de Paolo Guerrero.'),
  MarcoHistorico('2014', 'A casa da Fiel',
      'Inauguração da Arena em Itaquera, que recebeu a abertura da Copa do Mundo de 2014.'),
  MarcoHistorico('2025', 'Tetra da Copa do Brasil',
      'O Corinthians venceu o Vasco na final e conquistou sua quarta Copa do Brasil, além do 31º Campeonato Paulista no mesmo ano.'),
  MarcoHistorico('2026', 'Bi da Supercopa',
      'Vitória por 2 a 0 sobre o Flamengo em Brasília, com gols de Gabriel Paulista e Yuri Alberto, garantindo a segunda Supercopa do Brasil.'),
];

// ------------------------------------------------------------------
// TÍTULOS
// ------------------------------------------------------------------
class FotoTitulo {
  final String arquivo;
  final String legenda;
  const FotoTitulo(this.arquivo, this.legenda);
}

class Titulo {
  final String competicao;
  final IconData icone;
  final List<int> anos;
  final List<FotoTitulo> fotos;
  const Titulo(this.competicao, this.icone, this.anos, {this.fotos = const []});

  int get quantidade => anos.length;
}

const List<Titulo> titulos = [
  Titulo('Mundial de Clubes FIFA', Icons.public, [2000, 2012], fotos: [
    FotoTitulo('$_t/mundial_2012.jpg', 'Mundial 2012'),
    FotoTitulo('$_t/mundial_2000.jpg', 'Mundial 2000'),
  ]),
  Titulo('Copa Libertadores', Icons.emoji_events, [2012], fotos: [
    FotoTitulo('$_t/libertadores_2012.jpg', 'Libertadores 2012'),
  ]),
  Titulo('Recopa Sul-Americana', Icons.emoji_events_outlined, [2013]),
  Titulo('Campeonato Brasileiro', Icons.star,
      [1990, 1998, 1999, 2005, 2011, 2015, 2017], fotos: [
    FotoTitulo('$_t/brasileiro_2017.jpg', 'Brasileirão 2017'),
    FotoTitulo('$_t/brasileiro_2015.jpg', 'Brasileirão 2015'),
  ]),
  Titulo('Copa do Brasil', Icons.military_tech, [1995, 2002, 2009, 2025],
      fotos: [
        FotoTitulo('$_t/copa_do_brasil_2025.jpg', 'Copa do Brasil 2025'),
        FotoTitulo('$_t/copa_do_brasil_2009.jpg', 'Copa do Brasil 2009'),
      ]),
  Titulo('Supercopa do Brasil', Icons.workspace_premium, [1991, 2026], fotos: [
    FotoTitulo('$_t/supercopa_2026.jpg', 'Supercopa 2026'),
  ]),
  Titulo('Torneio Rio-São Paulo', Icons.handshake,
      [1950, 1953, 1954, 1966, 2002]),
  Titulo('Campeonato Paulista', Icons.location_city, [
    1914, 1916, 1922, 1923, 1924, 1928, 1929, 1930, 1937, 1938, 1939, 1941,
    1951, 1952, 1954, 1977, 1979, 1982, 1983, 1988, 1995, 1997, 1999, 2001,
    2003, 2009, 2013, 2017, 2018, 2019, 2025,
  ], fotos: [
    FotoTitulo('$_t/paulista_2025.jpg', 'Paulistão 2025'),
    FotoTitulo('$_t/paulista_historico.jpg', 'Paulistão – foto histórica'),
  ]),
];
