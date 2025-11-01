import 'package:get/get.dart';

import '../controllers/laporan_penghapusan_controller.dart';

class LaporanPenghapusanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LaporanPenghapusanController>(
      () => LaporanPenghapusanController(),
    );
  }
}
