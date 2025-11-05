import 'package:campo_minado/domain/components/depth_border.dart';
import 'package:campo_minado/domain/enums/tabuleiro_status.dart';
import 'package:campo_minado/presentation/controllers/game_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class StatusAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StatusAppBar({super.key});

  Color _getColor(final TabuleiroStatus status) {
    switch (status) {
      case TabuleiroStatus.IDLE:
        return Colors.grey;
      case TabuleiroStatus.PLAYING:
        return Colors.yellow;
      case TabuleiroStatus.WIN:
        return Colors.green[300]!;
      case TabuleiroStatus.LOOSE:
        return Colors.red[300]!;
    }
  }

  IconData _getIcon(final TabuleiroStatus status) {
    switch (status) {
      case TabuleiroStatus.IDLE:
        return Icons.sentiment_neutral;
      case TabuleiroStatus.PLAYING:
        return Icons.sentiment_satisfied;
      case TabuleiroStatus.WIN:
        return Icons.sentiment_very_satisfied;
      case TabuleiroStatus.LOOSE:
        return Icons.sentiment_very_dissatisfied;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(border: DepthBorder.negative()),
        padding: EdgeInsets.all(15),
        alignment: Alignment.bottomCenter,
        child: GetBuilder<GameController>(
          builder: (controller) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    border: DepthBorder.negative(),
                  ),
                  child: Text(
                    controller.bombasRestantes.toString().padLeft(3, "0"),
                    style: GoogleFonts.keaniaOne(
                      color: Colors.red,
                      fontSize: 47,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: _getColor(controller.gameStatus),
                  child: IconButton(
                    splashRadius: 25,
                    onPressed: controller.statusClicked,
                    icon: Icon(
                      _getIcon(controller.gameStatus),
                      color: Colors.black,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    border: DepthBorder.negative(),
                  ),
                  child: Text(
                    controller.currentTime.toString().padLeft(3, "0"),
                    style: GoogleFonts.keaniaOne(
                      color: Colors.red,
                      fontSize: 47,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(120);
}
