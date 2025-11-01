import 'package:get/get.dart';

import '../controllers/penghapusan_controller.dart';

class PenghapusanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PenghapusanController>(
      () => PenghapusanController(),
    );
  }
}
