import 'package:campo_minado/domain/enums/dificuldades.dart';
import 'package:campo_minado/presentation/controllers/game_controller.dart';
import 'package:campo_minado/presentation/widgets/campo_widget.dart';
import 'package:campo_minado/presentation/widgets/status_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/state_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class TabuleiroScreen extends GetView<GameController> {
  const TabuleiroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: StatusAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: controller.obx(
                (state) {
                  return Container(
                    margin: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Colors.black, width: 5),
                        left: BorderSide(color: Colors.black, width: 5),
                        right: BorderSide(color: Colors.white, width: 5),
                        bottom: BorderSide(color: Colors.white, width: 5),
                      ),
                    ),
                    child: GridView.builder(
                      itemCount: state!.colunas * state.linhas,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: state.colunas,
                      ),
                      itemBuilder: (context, index) {
                        final linha = index ~/ state.colunas;
                        final coluna = index % state.colunas;
                        final campo = state.campos[linha][coluna];
                        return CampoWidget(campo: campo);
                      },
                    ),
                  );
                },
                onEmpty: Center(
                  child: Text(
                    "Para Iniciar o Jogo clique no rostinho cinza logo acima!",
                    style: GoogleFonts.kodeMono(),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: GetBuilder<GameController>(
                builder: (controller) {
                  return Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed:
                              controller.dificuldade == Dificuldades.FACIL
                              ? null
                              : () => controller.alterarDificudade(
                                  Dificuldades.FACIL,
                                ),
                          child: Text("Fácil"),
                        ),
                      ),
                      Gap(15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed:
                              controller.dificuldade == Dificuldades.MEDIO
                              ? null
                              : () => controller.alterarDificudade(
                                  Dificuldades.MEDIO,
                                ),
                          child: Text("Médio"),
                        ),
                      ),
                      Gap(15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed:
                              controller.dificuldade == Dificuldades.DIFICIL
                              ? null
                              : () => controller.alterarDificudade(
                                  Dificuldades.DIFICIL,
                                ),
                          child: Text("Difícil"),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
