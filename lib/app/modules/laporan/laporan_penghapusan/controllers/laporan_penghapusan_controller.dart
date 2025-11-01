import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/laporan_penghapusan_model.dart';

class LaporanPenghapusanController extends GetxController {
  static final isLoading = false.obs;
  static final isLoadingFirst = false.obs;
  static final totalLaporan = 0.obs;
  static final totalBarangTersisa = 0.obs;
  static final totalBarangDihapus = 0.obs;
  static final totalBarangRusak = 0.obs;
  static final totalBarangHilang = 0.obs;
  static final totalBarangKadaluarsa = 0.obs;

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

  static final RxList<LaporanPenghapusanModel> listLaporanPenghapusan =
      <LaporanPenghapusanModel>[].obs;
  static final RxList<LaporanPenghapusanModel> listAllLaporanPenghapusan =
      <LaporanPenghapusanModel>[].obs;
  static final RxList<LaporanPenghapusanModel> filteredLaporanPenghapusan =
      <LaporanPenghapusanModel>[].obs;

  final laporanPenghapusan = [
    {
      "id": 1,
      "item_id": 101,
      "item_name": "Proyektor Epson X200",
      "serial_number": "SN123456",
      "department": "Teknologi Informasi",
      "deletion_date": "2025-09-01",
      "reason": "Rusak total setelah jatuh",
      "deleted_by": 5,
      "deleted_by_name": "Budi Santoso",
      "approved_by_name": "Manajer TI",
      "status": "Disetujui"
    },
    {
      "id": 2,
      "item_id": 102,
      "item_name": "Laptop Lenovo Thinkpad",
      "serial_number": "SN789012",
      "department": "Administrasi",
      "deletion_date": "2025-09-03",
      "reason": "Hilang saat perjalanan dinas",
      "deleted_by": 7,
      "deleted_by_name": "Siti Aminah",
      "approved_by_name": "Kepala Administrasi",
      "status": "Pending"
    },
    {
      "id": 3,
      "item_id": 103,
      "item_name": "AC LG 1 PK",
      "serial_number": "SN345678",
      "department": "Umum",
      "deletion_date": "2025-09-05",
      "reason": "Kadaluarsa dan tidak efisien energi",
      "deleted_by": 9,
      "deleted_by_name": "Agus Pranoto",
      "approved_by_name": "Kabag Umum",
      "status": "Disetujui"
    }
  ];

  @override
  void onInit() {
    listAllLaporanPenghapusan.value = laporanPenghapusan
        .map((e) => LaporanPenghapusanModel.fromJson(e))
        .toList();
    super.onInit();
  }
}
