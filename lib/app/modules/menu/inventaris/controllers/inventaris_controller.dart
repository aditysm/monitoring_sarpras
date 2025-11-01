// ignore: file_names
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/item_model.dart';

class InventarisController extends GetxController {
  var currentTab = 'Semua'.obs;
  static final RxList<ItemModel> listAllInventaris = <ItemModel>[].obs;
  var filterStatus = Rx<String?>(null);
  var filterTingkat = Rx<String?>(null);
  var filterAddByMe = Rx<bool>(false);
  var countFilter = 0.obs;
  var isSearch = false.obs;
  var isFilter = false.obs;
  static var isLoadingFirst = false.obs;
  static var isLoading = false.obs;
  var hasChanged = false.obs;
  var idInventaris = 0.obs;
  final selectedIndex = (-1).obs;

  var namaEvent = ''.obs;
  var cover = ''.obs;
  var deskripsiEvent = ''.obs;
  var tingkatEvent = 'provinsi'.obs;
  var waktuMulai = Rxn<DateTime>();
  var waktuSelesai = Rxn<DateTime>();

  var catatanPendaftaran = ''.obs;

  final RxString searchQuery = ''.obs;
  var isSearchVisible = false.obs;
  final searchFocusNode = FocusNode();
  final searchController = TextEditingController();

  void resetFilterEvent() {
    filterStatus.value = null;
    filterTingkat.value = null;
    filterAddByMe.value = false;
    countFilter.value = 0;
    isFilter.value = false;
  }

  final dataInventaris = [
    {
      "id": 1,
      "category_id": 1,
      "name": "Laptop Lab Komputer",
      "description": "Laptop untuk lab komputer",
      "brand": "Dell",
      "model": "Latitude 5520",
      "serial_number": "SN-LAB-001",
      "purchase_date": "2023-01-15",
      "purchase_price": 15000000.00,
      "condition": "baik",
      "status": "tersedia",
      "location": "Lab Komputer",
      "photo_url": "assets/images/laptop.jpg",
      "created_by": 101,
      "created_at": "2023-01-15 08:00:00",
      "updated_at": "2025-09-10 10:00:00"
    },
    {
      "id": 2,
      "category_id": 2,
      "name": "Proyektor Ruang Multimedia",
      "description": "Proyektor kelas multimedia",
      "brand": "Epson",
      "model": "X500",
      "serial_number": "SN-PRO-002",
      "purchase_date": "2022-09-10",
      "purchase_price": 10000000.00,
      "condition": "rusak_ringan",
      "status": "maintenance",
      "location": "Ruang Multimedia",
      "photo_url": "assets/images/proyektor.jpg",
      "created_by": 101,
      "created_at": "2022-09-10 08:00:00",
      "updated_at": "2025-09-10 10:00:00"
    },
    {
      "id": 3,
      "category_id": 3,
      "name": "Printer Administrasi",
      "description": "Printer untuk ruang tata usaha",
      "brand": "HP",
      "model": "LaserJet Pro M404",
      "serial_number": "SN-PRT-003",
      "purchase_date": "2021-05-20",
      "purchase_price": 3500000.00,
      "condition": "baik",
      "status": "dipinjam",
      "location": "Ruang Tata Usaha",
      "photo_url": "assets/images/printer.jpg",
      "created_by": 102,
      "created_at": "2021-05-20 09:00:00",
      "updated_at": "2025-09-10 10:00:00"
    },
    {
      "id": 4,
      "category_id": 4,
      "name": "Meja Guru Besar",
      "description": "Meja kayu untuk ruang guru besar",
      "brand": "IKEA",
      "model": "MK-900",
      "serial_number": "SN-MEJA-004",
      "purchase_date": "2020-03-05",
      "purchase_price": 2000000.00,
      "condition": "rusak_berat",
      "status": "dihapus",
      "location": "Ruang Guru Besar",
      "photo_url": "assets/images/meja.jpg",
      "created_by": 103,
      "created_at": "2020-03-05 08:30:00",
      "updated_at": "2025-09-10 10:00:00"
    },
    {
      "id": 5,
      "category_id": 5,
      "name": "AC Aula Utama",
      "description": "Pendingin ruangan untuk aula utama",
      "brand": "Daikin",
      "model": "FTKC50UVM4",
      "serial_number": "SN-AC-005",
      "purchase_date": "2019-11-12",
      "purchase_price": 7000000.00,
      "condition": "hilang",
      "status": "dihapus",
      "location": "Aula Utama",
      "photo_url": "assets/images/ac.jpg",
      "created_by": 104,
      "created_at": "2019-11-12 10:00:00",
      "updated_at": "2025-09-10 10:00:00"
    },
  ];

  @override
  void onInit() {
    listAllInventaris.value =
        dataInventaris.map((e) => ItemModel.fromJson(e)).toList();
    super.onInit();
  }

  void filterEvent({
    String? status,
    String? tingkat,
  }) {
    // isFilter.value = true;
    // var result = listAllEvent;
    // var activeFilters = <String, String>{};
    // var counter = 0;

    // if (status != null && status.isNotEmpty) {
    //   result = result.where((e) => e.multiEvent?.status == status).toList().obs;
    //   counter++;
    //   activeFilters["status"] = status;
    // }

    // if (tingkat != null && tingkat.isNotEmpty) {
    //   result =
    //       result.where((e) => e.multiEvent?.tingkat == tingkat).toList().obs;
    //   counter++;
    //   activeFilters["tingkat"] = tingkat;
    // }

    // filteredEvent.assignAll(result);
    // countFilter.value = counter;
    // isFilter.value = counter > 0;

    // print("Filtered Event: ${filteredEvent.length}");
    // print("Filter aktif: $activeFilters");
  }

  List<ItemModel> get filteredInventarisPage {
    return listAllInventaris.where((e) {
      return currentTab.value == 'Semua'
          ? true
          : currentTab.value == 'Tersedia'
              ? e.status == "tersedia"
              : currentTab.value == 'Dipinjam'
                  ? e.status == "dipinjam"
                  : currentTab.value == 'Maintenance'
                      ? e.status == "maintenance"
                      : currentTab.value == 'Dihapus'
                          ? e.status == "dihapus"
                          : true;
    }).toList();
  }

  void openAdd() {}
  void saveInventaris() {}
  void clearForm() {}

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

  // static Future<void> getAllEvents() async {
  //   isLoading.value = true;
  //   try {
  //     final response = await HttpService.request(
  //       url: ApiUrl.urlAllPertandinganMultiEventJuri,
  //       type: RequestType.get,
  //       showLoading: true,
  //       loadingMessage: "Mengambil Data Event...",
  //       errorMessage: "Gagal mengambil data!",
  //       onStatus: (statusCode) {
  //         if (statusCode >= 300) {
  //           ToastService.show(HttpService.getErrorMessage(statusCode));
  //         }
  //       },
  //       onError: (error) {
  //         ToastService.show(HttpService.getErrorMessageFromException(error));
  //       },
  //     );

  //     if (response != null && response["data"] != null) {
  //       if (!isLoadingFirst.value) {
  //         isLoadingFirst.value = true;
  //       }
  //       listAllEvent.assignAll(
  //         (response["data"] as List)
  //             .map((item) => PertandinganMultiEventJuriModel.fromJson(item))
  //             .toList(),
  //       );
  //     }
  //   } catch (e) {
  //     print(e);
  //   }
  //   isLoading.value = false;
  // }
} 

class Category {
  final int id;
  final String name;
  Category({required this.id, required this.name});
}
