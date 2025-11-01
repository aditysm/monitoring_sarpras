import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/laporan_peminjaman_model.dart';

class LaporanPeminjamanController extends GetxController {
  static final isLoading = false.obs;
  static final isLoadingFirst = false.obs;
  static final totalBarangTersisa = 0.obs;
  static final totalBarangDipinjam = 0.obs;
  static final totalBarangDikembalikan = 0.obs;
  static final totalBarangTerlambat = 0.obs;
  static final totalBarangRusak = 0.obs;
  static final totalBarangHilang = 0.obs;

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

  static final RxList<LaporanPeminjamanModel> listLaporanPeminjaman =
      <LaporanPeminjamanModel>[].obs;
  static final RxList<LaporanPeminjamanModel> listAllLaporanPeminjaman =
      <LaporanPeminjamanModel>[].obs;
  static final RxList<LaporanPeminjamanModel> filteredLaporanPeminjaman =
      <LaporanPeminjamanModel>[].obs;

  var laporanPeminjaman = [
    {
      "id": 1,
      "item_id": 101,
      "item_name": "Proyektor Epson XGA",
      "serial_number": "EPX-PRJ-2023-09",
      "jumlah": 1,
      "borrower_id": 11,
      "borrower_name": "Ahmad Fauzi",
      "department": "Guru Matematika",
      "borrow_date": "2025-09-02",
      "expected_return_date": "2025-09-05",
      "actual_return_date": "2025-09-04",
      "status": "returned",
      "purpose": "Digunakan untuk presentasi kelas X",
      "approved_by": 2,
      "approved_by_name": "Admin Inventaris"
    },
    {
      "id": 2,
      "item_id": 202,
      "item_name": "Laptop Asus VivoBook",
      "serial_number": "ASUS-2021-015",
      "jumlah": 1,
      "borrower_id": 12,
      "borrower_name": "Siti Aisyah",
      "department": "Guru Bahasa Inggris",
      "borrow_date": "2025-09-10",
      "expected_return_date": "2025-09-13",
      "actual_return_date": null,
      "status": "overdue",
      "purpose": "Persiapan lomba debat bahasa",
      "approved_by": 2,
      "approved_by_name": "Admin Inventaris"
    },
    {
      "id": 3,
      "item_id": 303,
      "item_name": "Speaker Aktif Polytron",
      "serial_number": "PLY-2020-777",
      "jumlah": 2,
      "borrower_id": 15,
      "borrower_name": "Budi Santoso",
      "department": "OSIS",
      "borrow_date": "2025-09-12",
      "expected_return_date": "2025-09-14",
      "actual_return_date": "2025-09-14",
      "status": "returned",
      "purpose": "Kegiatan pentas seni sekolah",
      "approved_by": 3,
      "approved_by_name": "Wakil Kepala Sekolah"
    },
    {
      "id": 4,
      "item_id": 404,
      "item_name": "Kamera DSLR Canon EOS 700D",
      "serial_number": "CANON-700D-999",
      "jumlah": 1,
      "borrower_id": 20,
      "borrower_name": "Dewi Lestari",
      "department": "Ekstrakurikuler Jurnalistik",
      "borrow_date": "2025-09-15",
      "expected_return_date": "2025-09-16",
      "actual_return_date": "2025-09-16",
      "status": "returned",
      "purpose": "Dokumentasi acara pramuka",
      "approved_by": 2,
      "approved_by_name": "Admin Inventaris"
    },
    {
      "id": 5,
      "item_id": 505,
      "item_name": "Whiteboard Portable",
      "serial_number": "WB-PORT-555",
      "jumlah": 1,
      "borrower_id": 30,
      "borrower_name": "Hendra Wijaya",
      "department": "Guru Fisika",
      "borrow_date": "2025-09-20",
      "expected_return_date": "2025-09-21",
      "actual_return_date": "2025-09-21",
      "status": "returned",
      "purpose": "Kegiatan remedial kelas XII",
      "approved_by": 3,
      "approved_by_name": "Wakil Kepala Sekolah"
    }
  ];

  @override
  void onInit() {
    listAllLaporanPeminjaman.value = laporanPeminjaman
        .map((e) => LaporanPeminjamanModel.fromJson(e))
        .toList();
    super.onInit();
  }


}
