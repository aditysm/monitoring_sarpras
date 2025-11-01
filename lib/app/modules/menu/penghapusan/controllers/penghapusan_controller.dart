import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/penghapusan_model.dart';

class PenghapusanController extends GetxController {
  var currentTab = 'Semua'.obs;
  static final RxList<PenghapusanModel> listAllPenghapusan =
      <PenghapusanModel>[].obs;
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

  final dataPenghapusan = [
    {
      "id": 1,
      "item_id": 1,
      "item_name": "Laptop Lab Komputer",
      "item_photo": "assets/images/laptop_rusak.jpg",
      "requested_by": 201,
      "requested_by_name": "Budi Santoso",
      "reason":
          "Laptop sudah tidak dapat diperbaiki (rusak parah motherboard).",
      "status": "pending",
      "approved_by": null,
      "approved_at": null,
      "created_at": "2025-09-01 09:15:00"
    },
    {
      "id": 2,
      "item_id": 2,
      "item_name": "Proyektor Ruang Multimedia",
      "item_photo": "assets/images/proyektor_rusak.jpg",
      "requested_by": 202,
      "requested_by_name": "Siti Aisyah",
      "reason":
          "Lampu proyektor sudah mati total dan biaya penggantian tidak ekonomis.",
      "status": "approved",
      "approved_by": 101,
      "approved_at": "2025-09-05 14:30:00",
      "created_at": "2025-09-02 10:20:00"
    },
    {
      "id": 3,
      "item_id": 3,
      "item_name": "Whiteboard Kelas 12 IPA",
      "item_photo": "assets/images/papan_rusak.jpg",
      "requested_by": 203,
      "requested_by_name": "Agus Pranoto",
      "reason":
          "Permukaan sudah tidak bisa dibersihkan walaupun diganti pembersih.",
      "status": "rejected",
      "approved_by": 101,
      "approved_at": "2025-09-07 11:00:00",
      "created_at": "2025-09-03 15:45:00"
    },
    {
      "id": 4,
      "item_id": 4,
      "item_name": "Kursi Guru Ruang Kelas",
      "item_photo": "assets/images/kursi_patah.jpg",
      "requested_by": 204,
      "requested_by_name": "Dewi Lestari",
      "reason":
          "Rangka kayu patah, sudah direparasi beberapa kali tapi tetap tidak kuat.",
      "status": "pending",
      "approved_by": null,
      "approved_at": null,
      "created_at": "2025-09-08 08:45:00"
    },
    {
      "id": 5,
      "item_id": 5,
      "item_name": "AC Ruang Guru",
      "item_photo": "assets/images/ac_rusak.jpg",
      "requested_by": 205,
      "requested_by_name": "Rizki Hidayat",
      "reason":
          "Kompresor rusak berat, biaya perbaikan lebih mahal daripada beli baru.",
      "status": "pending",
      "approved_by": null,
      "approved_at": null,
      "created_at": "2025-09-10 16:10:00"
    },
  ];

  List<PenghapusanModel> get filteredPenghapusanPage {
    return listAllPenghapusan.where((e) {
      switch (currentTab.value) {
        case 'Semua':
          return true;
        case 'Menunggu':
          return e.status == 'pending';
        case 'Disetujui':
          return e.status == 'approved';
        case 'Ditolak':
          return e.status == 'rejected';
        case 'Dihapus':
          return e.status == 'deleted';
        default:
          return true;
      }
    }).toList();
  }

  @override
  void onInit() {
    listAllPenghapusan.value =
        dataPenghapusan.map((e) => PenghapusanModel.fromJson(e)).toList();
    super.onInit();
  }

  var itemList = [
    {"id": 1, "name": "Proyektor Epson XGA"},
    {"id": 2, "name": "Laptop Dell Latitude"},
    {"id": 3, "name": "Printer Canon LBP6030"},
    {"id": 4, "name": "Kursi Kayu"},
  ];

  // Field controllers
  final reasonC = TextEditingController();

  // Rx state
  var selectedItem = "".obs;
  var filePhoto = Rxn<dynamic>();
  var photoUrl = "".obs;

  // Error
  var reasonError = "".obs;

  void handleChange([String? _]) {
    if (reasonC.text.isNotEmpty) reasonError.value = "";
  }

  bool validate() {
    bool valid = true;

    if (selectedItem.value.isEmpty) {
      Get.snackbar("Error", "Item wajib dipilih",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.7),
          colorText: Colors.white);
      valid = false;
    }
    if (reasonC.text.isEmpty) {
      reasonError.value = "Alasan wajib diisi";
      valid = false;
    }

    return valid;
  }

  Future<void> submit() async {
    if (!validate()) return;

    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 2));

      final deletionData = {
        "item_id": selectedItem.value,
        "item_photo": filePhoto.value?.path ?? photoUrl.value,
        "reason": reasonC.text,
      };

      debugPrint("Data penghapusan disubmit: $deletionData");

      Get.snackbar("Berhasil", "Data penghapusan berhasil disimpan",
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
