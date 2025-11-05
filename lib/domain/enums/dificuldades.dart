enum Dificuldades {
  FACIL(colunas: 8, linhas: 8, bombas: 6),
  MEDIO(colunas: 16, linhas: 16, bombas: 40),
  DIFICIL(colunas: 32, linhas: 32, bombas: 220);

  final int colunas;
  final int linhas;
  final int bombas;

  int get celulas => colunas * linhas;

  const Dificuldades({
    required this.colunas,
    required this.linhas,
    required this.bombas,
  });
}
