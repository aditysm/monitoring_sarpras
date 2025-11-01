import 'package:get/get.dart';

import '../controllers/data_barang_controller.dart';

class DataBarangBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataBarangController>(
      () => DataBarangController(),
    );
  }
}
