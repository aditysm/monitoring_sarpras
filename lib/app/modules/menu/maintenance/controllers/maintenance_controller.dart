import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/maintenance_model.dart';

class MaintenanceController extends GetxController {
  var currentTab = 'Semua'.obs;
  static final RxList<MaintenanceModel> listAllMaintenance =
      <MaintenanceModel>[].obs;
  var filterStatus = Rx<String?>(null);
  var filterTingkat = Rx<String?>(null);
  var filterAddByMe = Rx<bool>(false);
  var countFilter = 0.obs;
  var isSearch = false.obs;
  var isFilter = false.obs;
  static var isLoadingFirst = false.obs;
  static var isLoading = false.obs;
  var hasChanged = false.obs;
  var idMaintenance = 0.obs;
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

  final dataMaintenance = [
    {
      "id": 1,
      "item_id": 5001,
      "item_name": "Proyektor Epson XGA",
      "reported_by": 101,
      "reported_by_name": "Guru A",
      "issue_description": "Lampu proyektor mati total, tidak bisa digunakan.",
      "repair_description": null,
      "cost": 750000.00,
      "status": "in_progress",
      "technician": "Budi",
      "start_date": "2025-09-09",
      "end_date": null,
      "created_at": "2025-09-08 09:15:00"
    },
    {
      "id": 2,
      "item_id": 5002,
      "item_name": "Laptop Dell Latitude",
      "reported_by": 102,
      "reported_by_name": "Petugas B",
      "issue_description": "Beberapa tombol keyboard tidak berfungsi.",
      "repair_description": null,
      "cost": null,
      "status": "reported",
      "technician": null,
      "start_date": null,
      "end_date": null,
      "created_at": "2025-09-10 11:30:00"
    },
    {
      "id": 3,
      "item_id": 5003,
      "item_name": "Speaker Aktif Yamaha",
      "reported_by": 103,
      "reported_by_name": "Guru C",
      "issue_description": "Suara pecah saat volume tinggi.",
      "repair_description": "Sudah diganti tweeter.",
      "cost": 300000.00,
      "status": "completed",
      "technician": "Andi",
      "start_date": "2025-09-05",
      "end_date": "2025-09-07",
      "created_at": "2025-09-05 08:45:00"
    },
    {
      "id": 4,
      "item_id": 5004,
      "item_name": "Printer Canon LBP6030",
      "reported_by": 104,
      "reported_by_name": "Petugas D",
      "issue_description": "Kertas sering macet.",
      "repair_description": null,
      "cost": null,
      "status": "cancelled",
      "technician": null,
      "start_date": null,
      "end_date": null,
      "created_at": "2025-09-06 14:10:00"
    }
  ];

  @override
  void onInit() {
    listAllMaintenance.value =
        dataMaintenance.map((e) => MaintenanceModel.fromJson(e)).toList();
    super.onInit();
  }

  void openAdd() {}

  List<MaintenanceModel> get filteredMaintenancePage {
    return listAllMaintenance.where((e) {
      switch (currentTab.value) {
        case 'Semua':
          return true;
        case 'Dilaporkan':
          return e.status == 'reported';
        case 'Dalam Proses':
          return e.status == 'in_progress';
        case 'Selesai':
          return e.status == 'completed';
        case 'Dibatalkan':
          return e.status == 'cancelled';
        default:
          return true;
      }
    }).toList();
  }

  var itemsList = <Map<String, dynamic>>[
    {"id": 101, "name": "Proyektor Epson XGA"},
    {"id": 102, "name": "Laptop Dell Latitude"},
    {"id": 103, "name": "Speaker Aktif Yamaha"},
  ].obs;

  // Field controllers
  final issueC = TextEditingController();
  final repairC = TextEditingController();
  final costC = TextEditingController();
  final technicianC = TextEditingController();

  // Rx state
  var selectedItemId = RxnInt();
  var startDate = Rxn<DateTime>();
  var endDate = Rxn<DateTime>();

  // Error states
  var itemError = "".obs;
  var issueError = "".obs;

  void handleChange() {
    // Reset error ketika user mengubah input
    if (selectedItemId.value != null) itemError.value = "";
    if (issueC.text.isNotEmpty) issueError.value = "";
  }

  bool validate() {
    bool valid = true;

    if (selectedItemId.value == null) {
      itemError.value = "Item wajib dipilih";
      valid = false;
    }
    if (issueC.text.isEmpty) {
      issueError.value = "Deskripsi masalah wajib diisi";
      valid = false;
    }

    return valid;
  }

  Future<void> submit() async {
    if (!validate()) return;

    isLoading.value = true;

    try {
      // Simulasi delay request
      await Future.delayed(const Duration(seconds: 2));

      // Data yang dikirim ke backend
      final maintenanceData = {
        "item_id": selectedItemId.value,
        "issue_description": issueC.text,
        "repair_description": repairC.text.isEmpty ? null : repairC.text,
        "cost": costC.text.isEmpty ? null : double.tryParse(costC.text),
        "technician": technicianC.text.isEmpty ? null : technicianC.text,
        "start_date": startDate.value?.toIso8601String(),
        "end_date": endDate.value?.toIso8601String(),
      };
      debugPrint("Data Maintenance disubmit: $maintenanceData");

      Get.snackbar("Berhasil", "Data perawatan berhasil disimpan",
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
