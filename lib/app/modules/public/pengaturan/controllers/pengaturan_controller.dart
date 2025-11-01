import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';

class PengaturanController extends GetxController {
  bool get isDarkMode => AllMaterial.themeMode.value == ThemeMode.dark;

  static void toggleTheme(bool isOn) {
    final mode = isOn ? ThemeMode.dark : ThemeMode.light;
    AllMaterial.themeMode.value = mode;
    Get.changeThemeMode(mode);
    AllMaterial.box.write("themeMode", mode.toString().split('.').last);
  }
}
