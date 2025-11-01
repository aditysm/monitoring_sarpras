import 'package:get/get.dart';

import '../controllers/dashboard_petugas_controller.dart';

class DashboardPetugasBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardPetugasController>(
      () => DashboardPetugasController(),
    );
  }
}
