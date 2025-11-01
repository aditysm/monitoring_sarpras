import 'package:get/get.dart';

import '../controllers/laporan_maintenance_controller.dart';

class LaporanMaintenanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LaporanMaintenanceController>(
      () => LaporanMaintenanceController(),
    );
  }
}
