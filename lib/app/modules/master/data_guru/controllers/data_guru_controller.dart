import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/guru_model.dart';

class DataGuruController extends GetxController {
  var isSearch = false.obs;
  var isFilter = false.obs;
  var countFilter = 0.obs;
  static var isLoading = false.obs;
  final selectedIndex = (-1).obs;
  static var currentPage = 1.obs;
  static var recordCount = 0.obs;
  static var pageCount = 1.obs;
  RxInt filterIdKlub = RxInt(0);

  var hasChanged = false.obs;
  static final isLoadingFirst = false.obs;

  static final RxList<GuruModel> listGuru = <GuruModel>[].obs;
  static final RxList<GuruModel> listAllGuru = <GuruModel>[].obs;
  static final RxList<GuruModel> filteredGuru = <GuruModel>[].obs;

  final dataGuru = [
    {
      "id": 1,
      "username": "guru_andi",
      "email": "andi@guru.sch.id",
      "password_hash": "hash_1",
      "role": "guru",
      "full_name": "Andi Saputra",
      "department": "Matematika",
      "is_active": true,
      "created_at": "2025-09-10 11:30:00",
      "updated_at": "2025-09-10 11:30:00"
    },
    {
      "id": 2,
      "username": "guru_sari",
      "email": "sari@guru.sch.id",
      "password_hash": "hash_2",
      "role": "guru",
      "full_name": "Sari Lestari",
      "department": "Bahasa Indonesia",
      "is_active": true,
      "created_at": "2025-09-10 11:30:00",
      "updated_at": "2025-09-10 11:30:00"
    },
    {
      "id": 3,
      "username": "guru_budi",
      "email": "budi@guru.sch.id",
      "password_hash": "hash_3",
      "role": "guru",
      "full_name": "Budi Santoso",
      "department": "Fisika",
      "is_active": false,
      "created_at": "2025-09-10 11:30:00",
      "updated_at": "2025-09-10 11:30:00"
    }
  ];

  @override
  void onInit() {
    listAllGuru.value = dataGuru.map((e) => GuruModel.fromJson(e)).toList();
    super.onInit();
  }

  // Field controllers
  final usernameC = TextEditingController();
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  final fullNameC = TextEditingController();
  final departmentC = TextEditingController();

  // Rx state
  var obscurePassword = true.obs;

  // Error states
  var usernameError = "".obs;
  var emailError = "".obs;
  var passwordError = "".obs;
  var fullNameError = "".obs;

  @override
  void onClose() {
    usernameC.dispose();
    emailC.dispose();
    passwordC.dispose();
    fullNameC.dispose();
    departmentC.dispose();
    super.onClose();
  }

  void handleChange() {
    if (usernameC.text.isNotEmpty) usernameError.value = "";
    if (emailC.text.isNotEmpty) emailError.value = "";
    if (passwordC.text.isNotEmpty) passwordError.value = "";
    if (fullNameC.text.isNotEmpty) fullNameError.value = "";
  }

  bool validate() {
    bool valid = true;

    if (usernameC.text.isEmpty) {
      usernameError.value = "Username wajib diisi";
      valid = false;
    }
    if (emailC.text.isEmpty) {
      emailError.value = "Email wajib diisi";
      valid = false;
    }
    if (passwordC.text.isEmpty) {
      passwordError.value = "Password wajib diisi";
      valid = false;
    }
    if (fullNameC.text.isEmpty) {
      fullNameError.value = "Nama lengkap wajib diisi";
      valid = false;
    }

    return valid;
  }

  Future<void> submit() async {
    if (!validate()) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));

      final userData = {
        "username": usernameC.text,
        "email": emailC.text,
        "password_hash": passwordC.text,
        "full_name": fullNameC.text,
        "department": departmentC.text.isEmpty ? null : departmentC.text,
      };

      debugPrint("Data User disubmit: $userData");

      Get.snackbar("Berhasil", "Data user berhasil disimpan",
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Error", "Gagal menyimpan data: $e",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.7),
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
