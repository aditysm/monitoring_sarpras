import 'package:get/get.dart';

import '../modules/laporan/audit_log/bindings/audit_log_binding.dart';
import '../modules/laporan/audit_log/views/audit_log_view.dart';
import '../modules/laporan/laporan_maintenance/bindings/laporan_maintenance_binding.dart';
import '../modules/laporan/laporan_maintenance/views/laporan_maintenance_view.dart';
import '../modules/laporan/laporan_peminjaman/bindings/laporan_peminjaman_binding.dart';
import '../modules/laporan/laporan_peminjaman/views/laporan_peminjaman_view.dart';
import '../modules/laporan/laporan_penghapusan/bindings/laporan_penghapusan_binding.dart';
import '../modules/laporan/laporan_penghapusan/views/laporan_penghapusan_view.dart';
import '../modules/master/data_barang/bindings/data_barang_binding.dart';
import '../modules/master/data_barang/views/data_barang_view.dart';
import '../modules/master/data_guru/bindings/data_guru_binding.dart';
import '../modules/master/data_guru/views/data_guru_view.dart';
import '../modules/master/data_petugas/bindings/data_petugas_binding.dart';
import '../modules/master/data_petugas/views/data_petugas_view.dart';
import '../modules/menu/dashboard_admin/bindings/dashboard_admin_binding.dart';
import '../modules/menu/dashboard_admin/views/dashboard_admin_view.dart';
import '../modules/menu/dashboard_guru/bindings/dashboard_guru_binding.dart';
import '../modules/menu/dashboard_guru/views/dashboard_guru_view.dart';
import '../modules/menu/dashboard_petugas/bindings/dashboard_petugas_binding.dart';
import '../modules/menu/dashboard_petugas/views/dashboard_petugas_view.dart';
import '../modules/menu/inventaris/bindings/inventaris_binding.dart';
import '../modules/menu/inventaris/views/inventaris_view.dart';
import '../modules/menu/maintenance/bindings/maintenance_binding.dart';
import '../modules/menu/maintenance/views/maintenance_view.dart';
import '../modules/menu/peminjaman/bindings/peminjaman_binding.dart';
import '../modules/menu/peminjaman/views/peminjaman_view.dart';
import '../modules/menu/penghapusan/bindings/penghapusan_binding.dart';
import '../modules/menu/penghapusan/views/penghapusan_view.dart';
import '../modules/public/home/bindings/home_binding.dart';
import '../modules/public/home/views/home_view.dart';
import '../modules/public/login/bindings/login_binding.dart';
import '../modules/public/login/views/login_view.dart';
import '../modules/public/pengaturan/bindings/pengaturan_binding.dart';
import '../modules/public/pengaturan/views/pengaturan_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.PENGATURAN,
      page: () => const PengaturanView(),
      binding: PengaturanBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_ADMIN,
      page: () => const DashboardAdminView(),
      binding: DashboardAdminBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_PETUGAS,
      page: () => const DashboardPetugasView(),
      binding: DashboardPetugasBinding(),
    ),
    GetPage(
      name: _Paths.INVENTARIS,
      page: () => const InventarisView(),
      binding: InventarisBinding(),
    ),
    GetPage(
      name: _Paths.PEMINJAMAN,
      page: () => const PeminjamanView(),
      binding: PeminjamanBinding(),
    ),
    GetPage(
      name: _Paths.MAINTENANCE,
      page: () => const MaintenanceView(),
      binding: MaintenanceBinding(),
    ),
    GetPage(
      name: _Paths.PENGHAPUSAN,
      page: () => const PenghapusanView(),
      binding: PenghapusanBinding(),
    ),
    GetPage(
      name: _Paths.DATA_GURU,
      page: () => const DataGuruView(),
      binding: DataGuruBinding(),
    ),
    GetPage(
      name: _Paths.DATA_PETUGAS,
      page: () => const DataPetugasView(),
      binding: DataPetugasBinding(),
    ),
    GetPage(
      name: _Paths.DATA_BARANG,
      page: () => const DataBarangView(),
      binding: DataBarangBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_GURU,
      page: () => const DashboardGuruView(),
      binding: DashboardGuruBinding(),
    ),
    GetPage(
      name: _Paths.LAPORAN_PEMINJAMAN,
      page: () => const LaporanPeminjamanView(),
      binding: LaporanPeminjamanBinding(),
    ),
    GetPage(
      name: _Paths.LAPORAN_MAINTENANCE,
      page: () => const LaporanMaintenanceView(),
      binding: LaporanMaintenanceBinding(),
    ),
    GetPage(
      name: _Paths.LAPORAN_PENGHAPUSAN,
      page: () => const LaporanPenghapusanView(),
      binding: LaporanPenghapusanBinding(),
    ),
    GetPage(
      name: _Paths.AUDIT_LOG,
      page: () => const AuditLogView(),
      binding: AuditLogBinding(),
    ),
  ];
}
