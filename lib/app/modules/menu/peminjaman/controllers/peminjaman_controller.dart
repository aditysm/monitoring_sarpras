import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/peminjaman_model.dart';

class PeminjamanController extends GetxController {
  var currentTab = 'Semua'.obs;
  static final RxList<PeminjamanModel> listAllPeminjaman =
      <PeminjamanModel>[].obs;
  var filterStatus = Rx<String?>(null);
  var filterTingkat = Rx<String?>(null);
  var filterAddByMe = Rx<bool>(false);
  var countFilter = 0.obs;
  var isSearch = false.obs;
  var isFilter = false.obs;
  static var isLoadingFirst = false.obs;
  static var isLoading = false.obs;
  var hasChanged = false.obs;
  var idPeminjaman = 0.obs;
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

  final dataPeminjaman = [
    {
      "id": 1,
      "item_id": 1,
      "item_name": "Proyektor",
      "borrower_id": 201,
      "borrow_date": "2025-09-01",
      "expected_return_date": "2025-09-07",
      "actual_return_date": null,
      "purpose": "Dipakai untuk presentasi kelas XI",
      "status": "pending",
      "approved_by": null,
      "created_at": "2025-09-01 09:00:00"
    },
    {
      "id": 2,
      "item_id": 2,
      "item_name": "Laptop Acer",
      "borrower_id": 202,
      "borrow_date": "2025-08-25",
      "expected_return_date": "2025-08-28",
      "actual_return_date": "2025-08-28",
      "purpose": "Digunakan untuk seminar sekolah",
      "status": "returned",
      "approved_by": 101,
      "created_at": "2025-08-25 08:00:00"
    },
    {
      "id": 3,
      "item_id": 3,
      "item_name": "Printer Epson",
      "borrower_id": 203,
      "borrow_date": "2025-09-05",
      "expected_return_date": "2025-09-06",
      "actual_return_date": null,
      "purpose": "Cetak dokumen lomba",
      "status": "approved",
      "approved_by": 102,
      "created_at": "2025-09-05 10:00:00"
    },
    {
      "id": 4,
      "item_id": 4,
      "item_name": "Meja Besar",
      "borrower_id": 204,
      "borrow_date": "2025-08-20",
      "expected_return_date": "2025-08-22",
      "actual_return_date": null,
      "purpose": "Dipakai sementara untuk acara pertemuan",
      "status": "overdue",
      "approved_by": 103,
      "created_at": "2025-08-20 09:30:00"
    },
    {
      "id": 5,
      "item_id": 5,
      "item_name": "Proyektor",
      "borrower_id": 205,
      "borrow_date": "2025-09-02",
      "expected_return_date": "2025-09-04",
      "actual_return_date": null,
      "purpose": "Ingin dipakai di ruang OSIS",
      "status": "rejected",
      "approved_by": 104,
      "created_at": "2025-09-02 11:00:00"
    }
  ];

  @override
  void onInit() {
    listAllPeminjaman.value =
        dataPeminjaman.map((e) => PeminjamanModel.fromJson(e)).toList();
    super.onInit();
  }

  List<PeminjamanModel> get filteredPeminjamanPage {
    return listAllPeminjaman.where((e) {
      switch (currentTab.value) {
        case 'Semua':
          return true;
        case 'Pending':
          return e.status == 'pending';
        case 'Disetujui':
          return e.status == 'approved';
        case 'Ditolak':
          return e.status == 'rejected';
        case 'Dikembalikan':
          return e.status == 'returned';
        case 'Terlambat':
          return e.status == 'overdue';
        default:
          return true;
      }
    }).toList();
  }

  // Dropdown item (pilihan dari daftar item yang tersedia)
  final selectedItemId = Rxn<int>();

  // Expected return date
  final expectedReturnDate = Rxn<DateTime>();

  // Purpose (alasan peminjaman)
  final purposeC = TextEditingController();

  // Validasi error
  final itemError = ''.obs;
  final dateError = ''.obs;
  final purposeError = ''.obs;

  // Dummy daftar item (dropdown)
  final itemsList = [
    {"id": 101, "name": "Proyektor Epson XGA"},
    {"id": 102, "name": "Laptop Dell Latitude"},
    {"id": 103, "name": "Speaker Aktif Yamaha"},
    {"id": 104, "name": "Printer Canon LBP6030"},
    {"id": 105, "name": "Kamera Canon EOS"},
  ];


  /// Validasi per field
  void handleChange() {
    if (selectedItemId.value == null) {
      itemError.value = "Item wajib dipilih";
    } else {
      itemError.value = "";
    }

    if (expectedReturnDate.value == null) {
      dateError.value = "Tanggal kembali wajib dipilih";
    } else {
      dateError.value = "";
    }

    if (purposeC.text.trim().isEmpty) {
      purposeError.value = "Tujuan peminjaman wajib diisi";
    } else {
      purposeError.value = "";
    }
  }

  void openAdd(){}

  /// Submit form
  Future<void> submit() async {
    handleChange();

    // Jika ada error jangan lanjut
    if (itemError.isNotEmpty ||
        dateError.isNotEmpty ||
        purposeError.isNotEmpty) {
      return;
    }

    isLoading.value = true;

    final data = {
      "item_id": selectedItemId.value,
      "expected_return_date": expectedReturnDate.value?.toIso8601String(),
      "purpose": purposeC.text.trim(),
    };

    // Simulasi API call
    await Future.delayed(const Duration(seconds: 2));
    debugPrint("Peminjaman disimpan: $data");

    isLoading.value = false;
    Get.snackbar("Sukses", "Peminjaman berhasil disimpan");
  }
}
