import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/modules/laporan/audit_log/views/audit_log_view.dart';
import 'package:sarpras_smeda/app/modules/laporan/laporan_maintenance/views/laporan_maintenance_view.dart';
import 'package:sarpras_smeda/app/modules/laporan/laporan_peminjaman/views/laporan_peminjaman_view.dart';
import 'package:sarpras_smeda/app/modules/laporan/laporan_penghapusan/views/laporan_penghapusan_view.dart';
import 'package:sarpras_smeda/app/modules/master/data_barang/views/data_barang_view.dart';
import 'package:sarpras_smeda/app/modules/master/data_guru/views/data_guru_view.dart';
import 'package:sarpras_smeda/app/modules/master/data_petugas/views/data_petugas_view.dart';
import 'package:sarpras_smeda/app/modules/menu/dashboard_admin/views/dashboard_admin_view.dart';
import 'package:sarpras_smeda/app/modules/menu/dashboard_guru/views/dashboard_guru_view.dart';
import 'package:sarpras_smeda/app/modules/menu/dashboard_petugas/views/dashboard_petugas_view.dart';
import 'package:sarpras_smeda/app/modules/menu/inventaris/views/inventaris_view.dart';
import 'package:sarpras_smeda/app/modules/menu/maintenance/views/maintenance_view.dart';
import 'package:sarpras_smeda/app/modules/menu/peminjaman/views/peminjaman_view.dart';
import 'package:sarpras_smeda/app/modules/menu/penghapusan/views/penghapusan_view.dart';
import 'package:sarpras_smeda/app/modules/public/pengaturan/views/pengaturan_view.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';

class HomeController extends GetxController {
  var unreadNotificationCount = 3.obs;
  static final HomeController instance = Get.find();

  static final RxInt selectedIndex = 0.obs;
  static final RxInt selectedBeforeAdd = 0.obs;
  static var isLarge = false.obs;
  static final RxString pageName = ''.obs;
  static var isPageEdit = false.obs;
  static var isOpenInput = false.obs;
  static final Rxn<Widget> items = Rxn<Widget>();
  static final Rxn<VoidCallback> onSave = Rxn<VoidCallback>();
  static final Rxn<VoidCallback> onCancel = Rxn<VoidCallback>();
  static var isChangedInput = false.obs;

  static var isRefresh = false.obs;

  static void changePage(int index) {
    selectedIndex.value = index;
    if (!AllMaterial.isDesktop) {
      Get.back();
    }
  }

  static Future<void> onRefresh() async {}

  static void openTambahDataBaru({
    required Widget items,
    bool? isEdit,
    VoidCallback? onSave,
    VoidCallback? onCancel,
    String? name,
    RxBool? isChanged,
  }) {
    HomeController.items.value = items;
    HomeController.onSave.value = onSave;
    HomeController.onCancel.value = onCancel;
    HomeController.isPageEdit.value = isEdit ?? false;
    pageName.value = name ?? "Data Baru";
    HomeController.isOpenInput.value = true;
    if (isChanged != null) HomeController.isChangedInput = isChanged;
    changePage(98);
  }

  int get totalPageCount =>
      menuItems.length + masterItems.length + bottomItems.length;

  Widget get currentPage {
    if (AllMaterial.role.value.contains("admin")) {
      switch (selectedIndex.value) {
        // Menu Utama
        case 0:
          return DashboardAdminView();
        case 1:
          return InventarisView(); // full akses
        case 2:
          return PeminjamanView(); // approve
        case 3:
          return MaintenanceView(); // full
        case 4:
          return PenghapusanView(); // final decision

        // Master
        case 5:
          return DataPetugasView();
        case 6:
          return DataGuruView();
        case 7:
          return DataBarangView();

        // Laporan
        case 8:
          return LaporanPeminjamanView();
        case 9:
          return LaporanMaintenanceView();
        case 10:
          return LaporanPenghapusanView();
        case 11:
          return AuditLogView();

        // Bottom
        case 12:
          return PengaturanView();

        // Input tambahan
        case 98:
          return TambahDataBaru(
            items: items.value,
            onSave: onSave.value,
            onCancel: onCancel.value,
            isChanged: isChangedInput,
          );
        case 99:
          return LihatSelengkapnya(
            items: items.value,
            onCancel: onCancel.value,
          );
        default:
          return const SizedBox.shrink();
      }
    } else if (AllMaterial.role.value.contains("petugas")) {
      switch (selectedIndex.value) {
        // Menu Utama
        case 0:
          return DashboardPetugasView();
        case 1:
          return InventarisView(); // tambah/edit
        case 2:
          return PeminjamanView(); // approve
        case 3:
          return MaintenanceView(); // update
        case 4:
          return PenghapusanView(); // ajukan

        // Master
        case 5:
          return DataBarangView();

        // Laporan
        case 6:
          return LaporanPeminjamanView();
        case 7:
          return LaporanMaintenanceView();
        case 8:
          return LaporanPenghapusanView();

        // Bottom
        case 9:
          return PengaturanView();
        case 98:
          return TambahDataBaru(
            items: items.value,
            onSave: onSave.value,
            onCancel: onCancel.value,
            isChanged: isChangedInput,
          );
        case 99:
          return LihatSelengkapnya(
            items: items.value,
            onCancel: onCancel.value,
          );
        default:
          return const SizedBox.shrink();
      }
    } else if (AllMaterial.role.value.contains("guru")) {
      switch (selectedIndex.value) {
        // Menu Utama
        case 0:
          return DashboardGuruView();
        case 1:
          return PeminjamanView();
        case 2:
          return MaintenanceView();
        // Master
        case 3:
          return LaporanPeminjamanView();
        // Master
        case 4:
          return PengaturanView();
        case 98:
          return TambahDataBaru(
            items: items.value,
            onSave: onSave.value,
            onCancel: onCancel.value,
            isChanged: isChangedInput,
          );
        case 99:
          return LihatSelengkapnya(
            items: items.value,
            onCancel: onCancel.value,
          );
        default:
          return const SizedBox.shrink();
      }
    } else {
      return const SizedBox.shrink();
    }
  }

  List<Map<String, dynamic>> get menuItems {
    if (AllMaterial.role.value.contains("admin")) {
      return [
        {
          'icon': Icons.dashboard_outlined,
          'iconSelected': Icons.dashboard,
          'label': 'Dashboard',
        },
        {
          'icon': Icons.inventory_2_outlined,
          'iconSelected': Icons.inventory_2,
          'label': 'Inventaris',
        },
        {
          'icon': Icons.assignment_outlined,
          'iconSelected': Icons.assignment,
          'label': 'Peminjaman',
        },
        {
          'icon': Icons.build_outlined,
          'iconSelected': Icons.build,
          'label': 'Maintenance',
        },
        {
          'icon': CupertinoIcons.delete_simple,
          'iconSelected': CupertinoIcons.delete_solid,
          'label': 'Penghapusan',
        },
      ];
    } else if (AllMaterial.role.value.contains("petugas")) {
      return [
        {
          'icon': Icons.dashboard_outlined,
          'iconSelected': Icons.dashboard,
          'label': 'Dashboard',
        },
        {
          'icon': Icons.inventory_2_outlined,
          'iconSelected': Icons.inventory_2,
          'label': 'Inventaris',
        },
        {
          'icon': Icons.assignment_outlined,
          'iconSelected': Icons.assignment,
          'label': 'Peminjaman',
        },
        {
          'icon': Icons.build_outlined,
          'iconSelected': Icons.build,
          'label': 'Maintenance',
        },
        {
          'icon': CupertinoIcons.delete_simple,
          'iconSelected': CupertinoIcons.delete_solid,
          'label': 'Ajukan Penghapusan',
        },
      ];
    } else if (AllMaterial.role.value.contains("guru")) {
      return [
        {
          'icon': Icons.dashboard_outlined,
          'iconSelected': Icons.dashboard,
          'label': 'Dashboard',
        },
        {
          'icon': Icons.assignment_outlined,
          'iconSelected': Icons.assignment,
          'label': 'Peminjaman Saya',
        },
        {
          'icon': Icons.build_outlined,
          'iconSelected': Icons.build,
          'label': 'Ajukan Maintenance',
        },
      ];
    } else {
      return [];
    }
  }

  List<Map<String, dynamic>> get masterItems {
    if (AllMaterial.role.value.contains("admin")) {
      return [
        {
          'icon': Icons.people_outline,
          'iconSelected': Icons.people,
          'label': 'Data Petugas',
        },
        {
          'icon': Icons.person_outline,
          'iconSelected': Icons.person,
          'label': 'Data Guru',
        },
        {
          'icon': CupertinoIcons.cube_box,
          'iconSelected': CupertinoIcons.cube_box_fill,
          'label': 'Data Barang',
        },
      ];
    } else if (AllMaterial.role.value.contains("petugas")) {
      return [
        {
          'icon': CupertinoIcons.cube_box,
          'iconSelected': CupertinoIcons.cube_box_fill,
          'label': 'Data Barang',
        },
      ];
    } else {
      return [];
    }
  }

  List<Map<String, dynamic>> get laporanItems {
    if (AllMaterial.role.value.contains("admin")) {
      return [
        {
          'icon': Icons.assignment_outlined,
          'iconSelected': Icons.assignment,
          'label': 'Laporan Peminjaman',
        },
        {
          'icon': CupertinoIcons.wrench,
          'iconSelected': CupertinoIcons.wrench_fill,
          'label': 'Laporan Maintenance',
        },
        {
          'icon': Icons.delete_outline,
          'iconSelected': Icons.delete,
          'label': 'Laporan Penghapusan',
        },
        {
          'icon': Icons.history,
          'iconSelected': Icons.manage_history_sharp,
          'label': 'Audit Log',
        },
      ];
    } else if (AllMaterial.role.value.contains("petugas")) {
      return [
        {
          'icon': Icons.assignment_outlined,
          'iconSelected': Icons.assignment,
          'label': 'Laporan Peminjaman',
        },
        {
          'icon': CupertinoIcons.wrench,
          'iconSelected': CupertinoIcons.wrench_fill,
          'label': 'Laporan Maintenance',
        },
        {
          'icon': Icons.delete_outline,
          'iconSelected': Icons.delete,
          'label': 'Laporan Penghapusan',
        },
      ];
    } else if (AllMaterial.role.value.contains("guru")) {
      return [
        {
          'icon': Icons.assignment_outlined,
          'iconSelected': Icons.assignment,
          'label': 'Laporan Peminjaman',
        },
      ];
    } else {
      return [];
    }
  }

  final bottomItems = [
    {
      'icon': Icons.settings_outlined,
      'iconSelected': Icons.settings,
      'label': 'Pengaturan',
    },
    {
      'icon': Icons.logout_outlined,
      'iconSelected': Icons.logout,
      'label': 'Logout',
    },
  ];

  static RxString get currentTitle {
    if (AllMaterial.role.value.contains("admin")) {
      switch (selectedIndex.value) {
        case 0:
          return 'Dashboard Admin'.obs;
        case 1:
          return 'Data Inventaris'.obs;
        case 2:
          return 'Peminjaman Barang'.obs;
        case 3:
          return 'Perawatan & Maintenance'.obs;
        case 4:
          return 'Penghapusan Barang'.obs;

        // Master
        case 5:
          return 'Manajemen Petugas'.obs;
        case 6:
          return 'Manajemen Guru'.obs;
        case 7:
          return 'Data Barang'.obs;

        // Laporan
        case 8:
          return 'Laporan Peminjaman'.obs;
        case 9:
          return 'Laporan Maintenance'.obs;
        case 10:
          return 'Laporan Penghapusan'.obs;
        case 11:
          return 'Audit Log'.obs;

        case 12:
          return 'Pengaturan Aplikasi'.obs;
        case 98:
          return 'Setup ${pageName.value}'.obs;
        default:
          return ''.obs;
      }
    } else if (AllMaterial.role.value.contains("petugas")) {
      switch (selectedIndex.value) {
        case 0:
          return 'Dashboard Petugas'.obs;
        case 1:
          return 'Data Inventaris'.obs;
        case 2:
          return 'Peminjaman Barang'.obs;
        case 3:
          return 'Perawatan & Maintenance'.obs;
        case 4:
          return 'Ajukan Penghapusan'.obs;
        case 5:
          return 'Data Barang'.obs;
        case 6:
          return 'Laporan Peminjaman'.obs;
        case 7:
          return 'Laporan Maintenance'.obs;
        case 8:
          return 'Laporan Penghapusan'.obs;
        case 9:
          return 'Pengaturan Aplikasi'.obs;
        case 98:
          return 'Setup ${pageName.value}'.obs;
        default:
          return ''.obs;
      }
    } else if (AllMaterial.role.value.contains("guru")) {
      switch (selectedIndex.value) {
        case 0:
          return 'Dashboard Guru'.obs;
        case 1:
          return 'Peminjaman Saya'.obs;
        case 2:
          return 'Ajukan Maintenance'.obs;
        case 3:
          return 'Laporan Peminjaman'.obs;
        case 4:
          return 'Pengaturan Aplikasi'.obs;
        case 98:
          return 'Setup ${pageName.value}'.obs;
        default:
          return ''.obs;
      }
    } else {
      return ''.obs;
    }
  }

  RxString get currentSubtitle {
    if (AllMaterial.role.value.contains("admin")) {
      switch (selectedIndex.value) {
        case 0:
          return 'Ringkasan data & monitoring sarpras.'.obs;
        case 1:
          return 'Lihat & kelola data inventaris barang.'.obs;
        case 2:
          return 'Kelola seluruh transaksi peminjaman barang.'.obs;
        case 3:
          return 'Kelola Ajukan Maintenance & maintenance.'.obs;
        case 4:
          return 'Atur penghapusan barang aset sekolah.'.obs;
        case 5:
          return 'Kelola akun user petugas.'.obs;
        case 6:
          return 'Kelola akun user guru.'.obs;
        case 7:
          return 'Kelola daftar barang secara detail.'.obs;
        case 8:
          return 'Lihat laporan peminjaman barang.'.obs;
        case 9:
          return 'Lihat laporan maintenance barang.'.obs;
        case 10:
          return 'Lihat laporan penghapusan aset.'.obs;
        case 11:
          return 'Audit aktivitas & riwayat sistem.'.obs;
        case 12:
          return 'Pengaturan & preferensi aplikasi.'.obs;
        case 98:
          return 'Kelola data ${pageName.value}.'.obs;
        default:
          return ''.obs;
      }
    } else if (AllMaterial.role.value.contains("petugas")) {
      switch (selectedIndex.value) {
        case 0:
          return 'Ringkasan data & aktivitas harian.'.obs;
        case 1:
          return 'Kelola data barang & kondisinya.'.obs;
        case 2:
          return 'Proses & monitor peminjaman barang.'.obs;
        case 3:
          return 'Catat & update status maintenance.'.obs;
        case 4:
          return 'Ajukan penghapusan barang aset.'.obs;
        case 5:
          return 'Lihat & kelola data barang.'.obs;
        case 6:
          return 'Lihat laporan peminjaman barang.'.obs;
        case 7:
          return 'Lihat laporan maintenance barang.'.obs;
        case 8:
          return 'Lihat laporan penghapusan barang.'.obs;
        case 9:
          return 'Pengaturan & preferensi aplikasi.'.obs;
        case 98:
          return 'Kelola data ${pageName.value}.'.obs;
        default:
          return ''.obs;
      }
    } else if (AllMaterial.role.value.contains("guru")) {
      switch (selectedIndex.value) {
        case 0:
          return 'Ringkasan peminjaman & laporan barang.'.obs;
        case 1:
          return 'Ajukan & lihat peminjaman Anda.'.obs;
        case 2:
          return 'Laporkan kerusakan barang yang digunakan.'.obs;
        case 3:
          return 'Lihat laporan peminjaman barang.'.obs;
        case 4:
          return 'Pengaturan & preferensi aplikasi.'.obs;
        case 98:
          return 'Kelola data ${pageName.value}.'.obs;
        default:
          return ''.obs;
      }
    } else {
      return ''.obs;
    }
  }
}

class LihatSelengkapnya extends StatelessWidget {
  final Widget? items;
  final VoidCallback? onCancel;

  const LihatSelengkapnya({
    super.key,
    this.items,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (!focusNode.hasFocus) {
          focusNode.requestFocus();
        }
      },
    );
    return Shortcuts(
      shortcuts: {
        LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyS):
            const ActivateIntent(),
        LogicalKeySet(LogicalKeyboardKey.escape): const CancelIntent(),
      },
      child: Actions(
        actions: {
          CancelIntent: CallbackAction<CancelIntent>(
            onInvoke: (_) {
              HomeController.selectedIndex.value =
                  HomeController.selectedBeforeAdd.value;
              HomeController.changePage(HomeController.selectedBeforeAdd.value);
              HomeController.selectedBeforeAdd.value = 0;
              HomeController.isOpenInput.value = false;
              onCancel?.call();

              return null;
            },
          ),
        },
        child: Focus(
          focusNode: focusNode,
          autofocus: true,
          child: Scaffold(
            body: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 600;

                final actionButtons = Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AllMaterial.isDesktop
                        ? OutlinedButton.icon(
                            icon: const Icon(Icons.close),
                            label: const Text('Kembali'),
                            onPressed: () {
                              HomeController.selectedIndex.value =
                                  HomeController.selectedBeforeAdd.value;
                              HomeController.changePage(
                                  HomeController.selectedBeforeAdd.value);
                              HomeController.selectedBeforeAdd.value = 0;
                              HomeController.isOpenInput.value = false;
                              onCancel?.call();
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: theme.colorScheme.primary,
                              side: BorderSide(
                                color: theme.dividerColor,
                              ),
                            ),
                          )
                        : OutlinedButton(
                            onPressed: () {
                              HomeController.selectedIndex.value =
                                  HomeController.selectedBeforeAdd.value;
                              HomeController.changePage(
                                  HomeController.selectedBeforeAdd.value);
                              HomeController.selectedBeforeAdd.value = 0;
                              HomeController.isOpenInput.value = false;
                              onCancel?.call();
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: theme.colorScheme.primary,
                              side: BorderSide(
                                color: theme.dividerColor,
                              ),
                            ),
                            child: const Icon(Icons.close),
                          ),
                  ],
                );

                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!isSmall)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildHeader(context, theme),
                                actionButtons,
                              ],
                            )
                          else
                            _buildHeader(context, theme),
                          const SizedBox(height: 24),
                          Expanded(
                            child: SingleChildScrollView(
                              child: items ?? const SizedBox.shrink(),
                            ),
                          ),
                          if (isSmall) ...[
                            const SizedBox(height: 24),
                            actionButtons,
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Kelola Data ${HomeController.pageName.value}",
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "Periksa kembali data-data yang dibutuhkan",
          style: TextStyle(
            color:
                Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}

class TambahDataBaru extends StatelessWidget {
  final Widget? items;
  final VoidCallback? onSave;
  final VoidCallback? onCancel;
  final RxBool? isChanged;

  const TambahDataBaru({
    super.key,
    this.items,
    this.isChanged,
    this.onSave,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (!focusNode.hasFocus) {
          focusNode.requestFocus();
        }
      },
    );
    return Shortcuts(
      shortcuts: {
        LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyS):
            const ActivateIntent(),
        LogicalKeySet(LogicalKeyboardKey.escape): const CancelIntent(),
      },
      child: Actions(
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              onSave?.call();
              return null;
            },
          ),
          CancelIntent: CallbackAction<CancelIntent>(
            onInvoke: (_) {
              if (isChanged?.value ?? false) {
                AllMaterial.cusDialogValidasi(
                  onConfirm: () {
                    Get.back();
                    HomeController.selectedIndex.value =
                        HomeController.selectedBeforeAdd.value;
                    HomeController.changePage(
                        HomeController.selectedBeforeAdd.value);
                    HomeController.selectedBeforeAdd.value = 0;
                    HomeController.isOpenInput.value = false;
                    onCancel?.call();
                  },
                  title: "Batalkan Input",
                  subtitle: "Semua isian input akan hilang. Lanjutkan?",
                  onCancel: () => Get.back(),
                );
              } else {
                HomeController.selectedIndex.value =
                    HomeController.selectedBeforeAdd.value;
                HomeController.changePage(
                    HomeController.selectedBeforeAdd.value);
                HomeController.selectedBeforeAdd.value = 0;
                HomeController.isOpenInput.value = false;
                onCancel?.call();
              }
              return null;
            },
          ),
        },
        child: Focus(
          focusNode: focusNode,
          autofocus: true,
          child: Scaffold(
            body: LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 600;

                final actionButtons = Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      icon: const Icon(Icons.close),
                      label: const Text('Batal'),
                      onPressed: () {
                        if (isChanged?.value ?? false) {
                          AllMaterial.cusDialogValidasi(
                            onConfirm: () {
                              Get.back();
                              HomeController.selectedIndex.value =
                                  HomeController.selectedBeforeAdd.value;
                              HomeController.changePage(
                                  HomeController.selectedBeforeAdd.value);
                              HomeController.selectedBeforeAdd.value = 0;
                              HomeController.isOpenInput.value = false;
                              onCancel?.call();
                            },
                            title: "Batalkan Input",
                            subtitle:
                                "Semua isian input akan hilang. Lanjutkan?",
                            onCancel: () => Get.back(),
                          );
                        } else {
                          HomeController.selectedIndex.value =
                              HomeController.selectedBeforeAdd.value;
                          HomeController.changePage(
                              HomeController.selectedBeforeAdd.value);
                          HomeController.selectedBeforeAdd.value = 0;
                          HomeController.isOpenInput.value = false;
                          onCancel?.call();
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.colorScheme.primary,
                        side: BorderSide(
                          color: theme.dividerColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text('Simpan'),
                      onPressed: onSave,
                    ),
                  ],
                );

                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!isSmall)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildHeader(context, theme),
                                actionButtons,
                              ],
                            )
                          else
                            _buildHeader(context, theme),
                          const SizedBox(height: 24),
                          Expanded(
                            child: SingleChildScrollView(
                              child: items ?? const SizedBox.shrink(),
                            ),
                          ),
                          if (isSmall) ...[
                            const SizedBox(height: 24),
                            actionButtons,
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${HomeController.isPageEdit.value ? "Edit" : "Tambah"} Data ${HomeController.pageName.value}",
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        RichText(
          text: TextSpan(
            text: "Input yang ditandai dengan ",
            style: TextStyle(
              color: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.color
                  ?.withOpacity(0.7),
            ),
            children: [
              TextSpan(
                text: "*",
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextSpan(
                text: " tidak boleh kosong",
                style: TextStyle(
                  color: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.color
                      ?.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ActivateIntent extends Intent {
  const ActivateIntent();
}

class CancelIntent extends Intent {
  const CancelIntent();
}
