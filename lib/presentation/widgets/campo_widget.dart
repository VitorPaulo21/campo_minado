// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:math';

import 'package:campo_minado/domain/components/depth_border.dart';
import 'package:campo_minado/domain/models/campo.dart';
import 'package:campo_minado/presentation/controllers/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class CampoWidget extends GetView<GameController> {
  CampoWidget({required this.campo, super.key});

  final Campo campo;

  final List<Color> colors = [
    Colors.blue,
    Colors.green,
    Colors.red,
    Colors.blue[900]!,
    Colors.green[900]!,
    Colors.red[900]!,
    Colors.purple,
    Colors.deepPurple,
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => controller.abrir(campo),
      onLongPress: () => controller.mark(campo),
      onSecondaryTap: () => controller.mark(campo),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: campo.aberto ? Colors.grey : Colors.grey[400],
          border: campo.aberto
              ? Border.all(color: Colors.grey[600]!, width: 2)
              : DepthBorder.positive(),
        ),
        child: switch (campo) {
          Campo(explodido: true) => Icon(
            Icons.bug_report_outlined,
            color: Colors.red,
          ),
          Campo(aberto: true, minado: true) => Icon(
            Icons.bug_report_outlined,
            color: Colors.black,
          ),
          Campo(marcado: true) => Icon(Icons.flag_outlined),
          Campo(aberto: true, minado: false) => Text(
            campo.qtdVizinhosMinados > 0 ? "${campo.qtdVizinhosMinados}" : "",
            style: GoogleFonts.kodeMono(
              color: colors[max(campo.qtdVizinhosMinados - 1, 0)],
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),
          _ => null,
        },
      ),
    );
  }
}
