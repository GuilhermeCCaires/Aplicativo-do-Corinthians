import 'package:flutter_test/flutter_test.dart';

import 'package:corinthians_app/data/conteudo.dart';

void main() {
  test('lista de títulos não está vazia', () {
    expect(titulos, isNotEmpty);
    expect(historia, isNotEmpty);
  });
}
