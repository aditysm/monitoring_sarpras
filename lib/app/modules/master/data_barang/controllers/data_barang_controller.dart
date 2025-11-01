import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/item_model.dart';

class DataBarangController extends GetxController {
  var isSearch = false.obs;
  var isFilter = false.obs;
  var countFilter = 0.obs;
  static var isLoading = false.obs;
  final selectedIndex = (-1).obs;
  static var currentPage = 1.obs;
  static var recordCount = 0.obs;
  static var pageCount = 1.obs;
  RxInt filterIdKlub = RxInt(0);

  static var hasChanged = false.obs;
  static final isLoadingFirst = false.obs;

  static final RxList<ItemModel> listBarang = <ItemModel>[].obs;
  static final RxList<ItemModel> listAllBarang = <ItemModel>[].obs;
  static final RxList<ItemModel> filteredBarang = <ItemModel>[].obs;

  final dataBarang = [
    {
      "id": 101,
      "category_id": 10,
      "name": "Pulpen Biru",
      "description": "Pulpen untuk keperluan tulis-menulis",
      "brand": "Snowman",
      "model": null,
      "serial_number": null,
      "purchase_date": "2025-01-05",
      "purchase_price": 2000.00,
      "condition": "baik",
      "status": "tersedia",
      "location": "Kantor Administrasi",
      "photo_url": null,
      "created_by": 102,
      "created_at": "2025-01-05 08:00:00",
      "updated_at": "2025-09-10 10:00:00"
    },
    {
      "id": 102,
      "category_id": 11,
      "name": "Buku Catatan",
      "description": "Buku tulis standar untuk siswa",
      "brand": "Sinar Dunia",
      "model": null,
      "serial_number": null,
      "purchase_date": "2025-03-12",
      "purchase_price": 5000.00,
      "condition": "baik",
      "status": "tersedia",
      "location": "Kelas 10A",
      "photo_url": null,
      "created_by": 102,
      "created_at": "2025-03-12 08:00:00",
      "updated_at": "2025-09-10 10:00:00"
    },
  ];

  @override
  void onInit() {
    listAllBarang.value = dataBarang.map((e) => ItemModel.fromJson(e)).toList();
    super.onInit();
  }

  final nameC = TextEditingController();
  final descC = TextEditingController();
  final brandC = TextEditingController();
  final modelC = TextEditingController();
  final serialC = TextEditingController();
  final locationC = TextEditingController();
  final priceC = TextEditingController();

  // Dropdown / pilihan
  final selectedCategory = ''.obs;
  final condition = ''.obs;
  final status = ''.obs;

  // Date
  final purchaseDate = Rxn<DateTime>();

  // Foto
  final photoUrl = ''.obs;
  final filePhoto = Rx<File?>(null);

  // Validasi
  final nameError = ''.obs;

  // Dummy kategori
  final categoryList = [
    Category(id: 1, name: "Elektronik"),
    Category(id: 2, name: "Perabot"),
    Category(id: 3, name: "ATK"),
  ];

  @override
  void onClose() {
    nameC.dispose();
    descC.dispose();
    brandC.dispose();
    modelC.dispose();
    serialC.dispose();
    locationC.dispose();
    priceC.dispose();
    super.onClose();
  }

  /// Fungsi validasi onChange
  void handleChange([String? _]) {
    if (nameC.text.trim().isEmpty) {
      nameError.value = "Nama item wajib diisi";
    } else {
      nameError.value = "";
    }
  }

  /// Fungsi submit data
  Future<void> submit() async {
    handleChange();

    if (nameError.isNotEmpty) return;

    isLoading.value = true;

    final data = {
      "name": nameC.text.trim(),
      "description": descC.text.trim(),
      "brand": brandC.text.trim(),
      "model": modelC.text.trim(),
      "serial_number": serialC.text.trim(),
      "location": locationC.text.trim(),
      "purchase_price":
          priceC.text.isNotEmpty ? double.tryParse(priceC.text) : null,
      "purchase_date": purchaseDate.value?.toIso8601String(),
      "category_id": selectedCategory.value,
      "condition": condition.value,
      "status": status.value,
      "photo_url": filePhoto.value?.path ?? photoUrl.value,
    };

    // Simulasi API call
    await Future.delayed(const Duration(seconds: 2));
    debugPrint("Data tersimpan: $data");

    isLoading.value = false;
    Get.snackbar("Sukses", "Item berhasil disimpan");
  }
}

class Category {
  final int id;
  final String name;
  Category({required this.id, required this.name});
}
