import 'dart:math';

import 'package:campo_minado/domain/models/campo.dart';

class Tabuleiro {
  final int linhas;
  final int colunas;
  final int qtdeBombas;

  final List<List<Campo>> _campos = [];
  final List<Campo> _bombas = [];

  Tabuleiro({
    required this.linhas,
    required this.colunas,
    required this.qtdeBombas,
  }) {
    _criarCampos();
    _sortearMinas();
    _relacionarVizinhos();
  }

  void reiniciar() {
    for (final linha in _campos) {
      for (final campo in linha) {
        campo.reiniciar();
      }
    }

    _sortearMinas();
  }

  void revelarBombas() {
    for (final linha in _campos) {
      for (final campo in linha) {
        campo.revelarBomba();
      }
    }
  }

  void _criarCampos() {
    _campos.clear();
    for (int linha = 0; linha < linhas; linha++) {
      List<Campo> row = List.from([]);
      for (int coluna = 0; coluna < colunas; coluna++) {
        row.add(Campo(linha: linha, coluna: coluna));
      }
      _campos.add(row);
    }
  }

  void _relacionarVizinhos() {
    for (final campo in _campos) {
      for (final vizinho in campo) {
        vizinho.qtdVizinhosMinados = _numeroDeVisinhosMinados(vizinho);
      }
    }
  }

  int _numeroDeVisinhosMinados(final Campo campo) {
    return _getVizinhos(campo).where((item) => item.minado).length;
  }

  List<Campo> getVizinhosSeguros(final Campo campo) {
    final vizinhos = _getVizinhos(campo);
    return vizinhos.any((item) => item.minado)
        ? []
        : vizinhos.where((item) => !item.aberto).toList();
  }

  List<Campo> _getVizinhos(final Campo campo) {
    final List<Campo> vizinhos = [];
    if (campo.linha > 0) {
      final top = _campos[campo.linha - 1];
      vizinhos.addAll(_getVizinhosHorizontais(top, campoAtual: campo));
    }

    final middle = _campos[campo.linha];
    vizinhos.addAll(_getVizinhosHorizontais(middle, campoAtual: campo));

    if (campo.linha < linhas - 1) {
      final bottom = _campos[campo.linha + 1];
      vizinhos.addAll(_getVizinhosHorizontais(bottom, campoAtual: campo));
    }

    return vizinhos;
  }

  List<Campo> _getVizinhosHorizontais(
    final List<Campo> campos, {
    required final Campo campoAtual,
  }) {
    final start = campoAtual.coluna > 0 ? campoAtual.coluna - 1 : 0;
    final end =
        campoAtual.coluna + (campoAtual.coluna == campos.length - 1 ? 1 : 2);

    return campos
        .sublist(start, end)
        .where((item) => item != campoAtual)
        .toList();
  }

  void _sortearMinas() {
    final Random random = Random();

    if (qtdeBombas > linhas * colunas) {
      throw Exception(
        "A quantidade de bombas nao pode ser maior que linhas * colunas",
      );
    }

    while (_bombas.length < qtdeBombas) {
      final ponto = Point(random.nextInt(linhas), random.nextInt(colunas));

      if (_bombas.any(
        (bomba) => bomba.linha == ponto.x && bomba.coluna == ponto.y,
      )) {
        continue;
      }

      final campo = _campos[ponto.x][ponto.y];

      campo.minar();
      _bombas.add(campo);
    }
  }

  List<List<Campo>> get campos => _campos;

  bool get isResolvido =>
      _campos.every((linha) => linha.every((coluna) => coluna.isResolvido()));
}
