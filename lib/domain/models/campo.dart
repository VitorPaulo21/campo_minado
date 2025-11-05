// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:campo_minado/domain/models/campo_explodido_exception.dart';

class Campo {
  final int linha;
  final int coluna;

  bool _aberto = false;
  bool _marcado = false;
  bool _minado = false;
  bool _explodido = false;
  int _qtdVizinhosMinados = 0;

  Campo({required this.linha, required this.coluna});

  void adicionarVisinho(final Campo campo) {
    final deltaLinha = (linha - campo.linha).abs();
    final deltaColuna = (coluna - campo.coluna).abs();

    if (deltaLinha == 0 && deltaColuna == 0) {
      return;
    }

    if (deltaColuna <= 1 && deltaLinha <= 1) {
      adicionarVisinho(campo);
    }
  }

  void abrir() {
    if (_aberto) {
      return;
    }

    _aberto = true;

    if (_minado) {
      throw CampoExplodidoException();
    }
  }

  void revelarBomba() {
    if (_minado) {
      _aberto = true;
    }
  }

  void minar() {
    _minado = true;
  }

  void alternarMarcacao() {
    _marcado = !_marcado;
  }

  void reiniciar() {
    _aberto = false;
    _marcado = false;
    _minado = false;
    _explodido = false;
  }

  bool get minado => _minado;
  bool get marcado => _marcado;
  bool get aberto => _aberto;
  bool get explodido => _explodido;
  set explodido(final bool value) => _explodido = value;
  int get qtdVizinhosMinados => _qtdVizinhosMinados;
  set qtdVizinhosMinados(final int value) => _qtdVizinhosMinados = value;

  bool isResolvido() {
    final bool minadoEMarcado = _minado && _marcado;
    final bool seguroEAberto = !_minado && _aberto;

    return minadoEMarcado || seguroEAberto;
  }

  @override
  bool operator ==(covariant Campo other) {
    if (identical(this, other)) return true;

    return other.linha == linha && other.coluna == coluna;
  }

  @override
  int get hashCode {
    return linha.hashCode ^ coluna.hashCode;
  }
}
