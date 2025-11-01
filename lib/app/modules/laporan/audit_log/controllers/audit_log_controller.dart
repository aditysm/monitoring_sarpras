import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/audit_log_model.dart';

class AuditLogController extends GetxController {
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

  static final RxList<AuditLog> listAudit = <AuditLog>[].obs;
  static final RxList<AuditLog> listAllAudit = <AuditLog>[].obs;
  static final RxList<AuditLog> filteredAudit = <AuditLog>[].obs;

  var rawLogs = [
    {
      "id": 1,
      "user_id": 101,
      "user_name": "Admin Utama",
      "action": "INSERT",
      "table_name": "barang",
      "record_id": 5001,
      "old_values": {
        "nama_barang": "Proyektor Epson XGA",
        "status": "Baik",
        "lokasi": "Lab Komputer"
      },
      "new_values": {
        "nama_barang": "Proyektor Epson XGA",
        "status": "Kurang Baik",
        "lokasi": "Lab Komputer"
      },
      "ip_address": "192.168.1.10",
      "created_at": "2025-09-10 09:30:00"
    },
    {
      "id": 2,
      "user_id": 102,
      "user_name": "Petugas B",
      "action": "UPDATE",
      "table_name": "peminjaman",
      "record_id": 2001,
      "old_values": {"status": "Dipinjam"},
      "new_values": {"status": "Dikembalikan", "tanggal_kembali": "2025-09-09"},
      "ip_address": "192.168.1.20",
      "created_at": "2025-09-10 10:15:00"
    },
    {
      "id": 3,
      "user_id": 103,
      "user_name": "Guru C",
      "action": "DELETE",
      "table_name": "maintenance",
      "record_id": 3005,
      "old_values": {
        "barang_id": 5001,
        "keterangan": "Lampu proyektor mati",
        "status": "Menunggu"
      },
      "new_values": {
        "barang_id": 5001,
        "keterangan": "Lampu proyektor mati",
        "status": "Selesai"
      },
      "ip_address": "192.168.1.30",
      "created_at": "2025-09-10 11:00:00"
    }
  ];

  @override
  void onInit() {
    listAllAudit.value = rawLogs.map((e) => AuditLog.fromJson(e)).toList();
    super.onInit();
  }
}
