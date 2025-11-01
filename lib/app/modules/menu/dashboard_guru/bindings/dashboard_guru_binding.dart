import 'package:get/get.dart';

import '../controllers/dashboard_guru_controller.dart';

class DashboardGuruBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardGuruController>(
      () => DashboardGuruController(),
    );
  }
}
