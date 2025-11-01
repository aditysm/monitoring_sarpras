import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/laporan_maintenance_model.dart';

class LaporanMaintenanceController extends GetxController {
  static final isLoading = false.obs;
  static final isLoadingFirst = false.obs;
  static final totalLaporan = 0.obs;
  static final totalDikerjakan = 0.obs;
  static final totalSelesai = 0.obs;
  static final totalSedangDikerjakan = 0.obs;
  static final totalBiaya = 0.obs;
  static final totalBarangPernahMaintenance = 0.obs;
  final ScrollController horizontalController = ScrollController();
  var isSearch = false.obs;
  var isFilter = false.obs;
  var countFilter = 0.obs;
  final selectedIndex = (-1).obs;
  static var currentPage = 1.obs;
  static var recordCount = 0.obs;
  static var pageCount = 1.obs;
  RxInt filterIdKlub = RxInt(0);

  var hasChanged = false.obs;

  static final RxList<LaporanMaintenanceModel> listLaporanMaintenance =
      <LaporanMaintenanceModel>[].obs;
  static final RxList<LaporanMaintenanceModel> listAllLaporanMaintenance =
      <LaporanMaintenanceModel>[].obs;
  static final RxList<LaporanMaintenanceModel> filteredLaporanMaintenance =
      <LaporanMaintenanceModel>[].obs;

  var laporanMaintenance = [
    {
      "id": 1,
      "item_id": 101,
      "item_name": "Proyektor Epson XGA",
      "serial_number": "EPX-PRJ-2023-09",
      "reported_by": 11,
      "reported_by_name": "Ahmad Fauzi",
      "department": "Guru Matematika",
      "issue_date": "2025-09-05",
      "maintenance_date": "2025-09-06",
      "completed_date": "2025-09-07",
      "status": "completed",
      "issue_description":
          "Proyektor tidak mau menyala, kemungkinan lampu rusak.",
      "action_taken": "Penggantian lampu proyektor dengan spare part baru.",
      "handled_by": 1001,
      "handled_by_name": "Teknisi IT Sekolah",
      "cost": 750000
    },
    {
      "id": 2,
      "item_id": 202,
      "item_name": "Laptop Asus VivoBook",
      "serial_number": "ASUS-2021-015",
      "reported_by": 12,
      "reported_by_name": "Siti Aisyah",
      "department": "Guru Bahasa Inggris",
      "issue_date": "2025-09-11",
      "maintenance_date": "2025-09-12",
      "completed_date": null,
      "status": "in_progress",
      "issue_description": "Laptop sering hang saat digunakan.",
      "action_taken": "Sedang dilakukan pengecekan software dan hardware.",
      "handled_by": 1002,
      "handled_by_name": "Staff IT Lab Komputer",
      "cost": null
    },
    {
      "id": 3,
      "item_id": 303,
      "item_name": "Speaker Aktif Polytron",
      "serial_number": "PLY-2020-777",
      "reported_by": 15,
      "reported_by_name": "Budi Santoso",
      "department": "OSIS",
      "issue_date": "2025-09-13",
      "maintenance_date": "2025-09-14",
      "completed_date": "2025-09-14",
      "status": "completed",
      "issue_description": "Salah satu speaker tidak mengeluarkan suara.",
      "action_taken": "Penggantian kabel internal dan solder ulang konektor.",
      "handled_by": 1001,
      "handled_by_name": "Teknisi IT Sekolah",
      "cost": 150000
    },
    {
      "id": 4,
      "item_id": 404,
      "item_name": "Kamera DSLR Canon EOS 700D",
      "serial_number": "CANON-700D-999",
      "reported_by": 20,
      "reported_by_name": "Dewi Lestari",
      "department": "Ekstrakurikuler Jurnalistik",
      "issue_date": "2025-09-16",
      "maintenance_date": "2025-09-17",
      "completed_date": "2025-09-18",
      "status": "completed",
      "issue_description": "Lensa kamera berembun saat digunakan.",
      "action_taken": "Pembersihan lensa dan pemasangan silica gel.",
      "handled_by": 1003,
      "handled_by_name": "Vendor Servis Kamera",
      "cost": 300000
    },
    {
      "id": 5,
      "item_id": 505,
      "item_name": "Whiteboard Portable",
      "serial_number": "WB-PORT-555",
      "reported_by": 30,
      "reported_by_name": "Hendra Wijaya",
      "department": "Guru Fisika",
      "issue_date": "2025-09-21",
      "maintenance_date": "2025-09-22",
      "completed_date": null,
      "status": "cancelled",
      "issue_description": "Roda whiteboard macet dan tidak bisa digeser.",
      "action_taken": null,
      "handled_by": null,
      "handled_by_name": null,
      "cost": null
    }
  ];

  @override
  void onInit() {
    listAllLaporanMaintenance.value = laporanMaintenance
        .map((e) => LaporanMaintenanceModel.fromJson(e))
        .toList();
    super.onInit();
  }

}
