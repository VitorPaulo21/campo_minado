import 'package:campo_minado/presentation/controllers/game_controller.dart';
import 'package:get/get.dart';

class HomeBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(GameController());
  }
}
