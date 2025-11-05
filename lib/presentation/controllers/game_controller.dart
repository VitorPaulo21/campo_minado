import 'dart:async';
import 'dart:ui';

import 'package:campo_minado/domain/enums/dificuldades.dart';
import 'package:campo_minado/domain/enums/tabuleiro_status.dart';
import 'package:campo_minado/domain/models/campo.dart';
import 'package:campo_minado/domain/models/tabuleiro.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GameController extends GetxController with StateMixin<Tabuleiro> {
  TabuleiroStatus gameStatus = TabuleiroStatus.IDLE;
  int currentTime = 0;
  int bombasRestantes = 0;
  Timer? timer;
  Dificuldades dificuldade = Dificuldades.FACIL;

  @override
  void onInit() {
    change(value, status: RxStatus.empty());
    super.onInit();
  }

  void statusClicked() {
    if (gameStatus case TabuleiroStatus.IDLE) {
      start();
      return;
    }

    reestart();
  }

  void reestart() {
    value?.reiniciar();
    currentTime = 0;
    bombasRestantes = 0;
    timer?.cancel();
    gameStatus = TabuleiroStatus.IDLE;
    change(value, status: RxStatus.empty());
  }

  Future<void> start() async {
    gameStatus = TabuleiroStatus.PLAYING;
    change(value, status: RxStatus.loading());

    final screenWidth = Get.mediaQuery.size.width;
    final fitColunas = screenWidth ~/ 37;
    final colunas = fitColunas > dificuldade.colunas
        ? dificuldade.colunas
        : fitColunas;

    final lines = dificuldade.celulas ~/ colunas;

    final tabuleiro = Tabuleiro(
      linhas: lines,
      colunas: colunas,
      qtdeBombas: dificuldade.bombas,
    );
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      currentTime++;
      update();
    });

    bombasRestantes = dificuldade.bombas;

    change(tabuleiro, status: RxStatus.success());
  }

  void alterarDificudade(final Dificuldades value) {
    dificuldade = value;
    reestart();
  }

  void mark(final Campo campo) {
    if (gameStatus == TabuleiroStatus.PLAYING) {
      if (bombasRestantes == 0) {
        return;
      }

      campo.alternarMarcacao();
      if (campo.marcado) {
        bombasRestantes--;
      } else {
        bombasRestantes++;
      }
      update();
      checharResolvido();
    }
  }

  void abrir(final Campo campo) {
    if (gameStatus == TabuleiroStatus.PLAYING) {
      try {
        campo.abrir();
        value?.getVizinhosSeguros(campo).forEach((item) {
          abrir(item);
        });
        update();
      } catch (e) {
        campo.explodido = true;
        value?.revelarBombas();
        gameStatus = TabuleiroStatus.LOOSE;
        timer?.cancel();
        update();
      }
      checharResolvido();
    }
  }

  Future<void> showWinDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha((0.15 * 255).toInt()),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.white.withAlpha((0.3 * 255).toInt()),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Você Venceu!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Parabéns voce venceu clique no rostinho para reiniciar o jogo",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withAlpha((0.9 * 255).toInt()),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: Get.back,
                    child: const Text(
                      "OK",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void checharResolvido() {
    if (bombasRestantes == 0 && (value?.isResolvido ?? false)) {
      gameStatus = TabuleiroStatus.WIN;
      timer?.cancel();
      showWinDialog(Get.context!);
    }
  }
}
