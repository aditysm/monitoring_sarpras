import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/audit_log_model.dart';
import 'package:sarpras_smeda/app/data/models/maintenance_model.dart';
import 'package:sarpras_smeda/app/modules/master/data_barang/controllers/data_barang_controller.dart';
import 'package:sarpras_smeda/app/modules/master/data_barang/views/data_barang_view.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_colors.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:intl/intl.dart';

import '../controllers/dashboard_admin_controller.dart';

final controller = Get.put(DashboardAdminController());
final barangController = Get.put(DataBarangController());

class DashboardAdminView extends GetView<DashboardAdminController> {
  const DashboardAdminView({super.key});
  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 1024;
    RxList<AuditLog> logs = <AuditLog>[].obs;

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
        "new_values": {
          "status": "Dikembalikan",
          "tanggal_kembali": "2025-09-09"
        },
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

    logs.value = rawLogs.map((e) => AuditLog.fromJson(e)).toList();

    RxList<MaintenanceModel> maintenances = <MaintenanceModel>[].obs;

    var rawMaintenances = [
      {
        "id": 1,
        "item_id": 5001,
        "item_name": "Proyektor Epson XGA",
        "reported_by": 101,
        "reported_by_name": "Guru A",
        "issue_description":
            "Lampu proyektor mati total, tidak bisa digunakan.",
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

    maintenances.value =
        rawMaintenances.map((e) => MaintenanceModel.fromJson(e)).toList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              final banners = controller.banners;
              if (DashboardAdminController.isLoading.value) {
                return const SizedBox.shrink();
              }

              final double bannerHeight =
                  AllMaterial.isDesktop ? (isLargeScreen ? 220 : 200) : 180;

              return SizedBox(
                height: bannerHeight,
                width: double.infinity,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: controller.pageController,
                      pageSnapping: true,
                      itemCount: banners.length,
                      onPageChanged: (index) {
                        controller.currentBannerIndex.value = index;
                      },
                      itemBuilder: (context, index) {
                        final item = banners[index];
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              item.image,
                              fit: BoxFit.cover,
                              gaplessPlayback: true,
                            ),
                            Container(
                              color: Colors.black.withOpacity(0.4),
                            ),
                            Positioned(
                              left: isLargeScreen ? 32 : 16,
                              right: isLargeScreen ? 32 : 16,
                              top: isLargeScreen ? 60 : 60,
                              child: Column(
                                crossAxisAlignment: isLargeScreen
                                    ? CrossAxisAlignment.start
                                    : CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    item.title,
                                    textAlign: isLargeScreen
                                        ? TextAlign.start
                                        : TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          fontSize: isLargeScreen ? 28 : 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item.subtitle,
                                    textAlign: isLargeScreen
                                        ? TextAlign.start
                                        : TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: isLargeScreen ? 16 : 14,
                                          color: Colors.white70,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    Positioned(
                      bottom: isLargeScreen ? 24 : 12,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            List.generate(controller.banners.length, (index) {
                          final isActive =
                              controller.currentBannerIndex.value == index;
                          return GestureDetector(
                            onTap: () => controller.jumpToBanner(index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: isActive ? 20 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              );
            }),
            Obx(
              () {
                if (DashboardAdminController.isLoading.value) {
                  return Container(
                    alignment: Alignment.center,
                    height: Get.height - 250,
                    child: AppLoadingIndicator(
                      showText: true,
                      message: "Memuat data terbaru...",
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: isLargeScreen
                          ? CrossAxisAlignment.start
                          : CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Rekap Data",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _SummaryCard(
                              icon: CupertinoIcons.cube_box,
                              title: "Total Barang",
                              value: DashboardAdminController.totalBarang,
                              accentColor: Colors.teal,
                              change: "Aset Terdata",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.check_mark_circled,
                              title: "Barang Baik",
                              value: DashboardAdminController.totalBarangBaik,
                              accentColor: Colors.green,
                              change: "Layak Pakai",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.exclamationmark_triangle,
                              title: "Barang Rusak",
                              value: DashboardAdminController.totalBarangRusak,
                              accentColor: Colors.orange,
                              change: "Butuh Perbaikan",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.wrench,
                              title: "Maintenance",
                              value: DashboardAdminController
                                  .totalBarangMaintenance,
                              accentColor: Colors.brown,
                              change: "Sedang Diperbaiki",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.doc_plaintext,
                              title: "Peminjaman Aktif",
                              value:
                                  DashboardAdminController.totalPeminjamanAktif,
                              accentColor: Colors.blue,
                              change: "Barang Dipinjam",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.time,
                              title: "Peminjaman Terlambat",
                              value: DashboardAdminController
                                  .totalPeminjamanTerlambat,
                              accentColor: Colors.purple,
                              change: "Belum Dikembalikan",
                              isLargeScreen: isLargeScreen,
                            ),
                          ],
                        ),
                        // Column(
                        //   crossAxisAlignment: isLargeScreen
                        //       ? CrossAxisAlignment.start
                        //       : CrossAxisAlignment.center,
                        //   children: [
                        //     const SizedBox(height: 32),
                        //     Text(
                        //       "Event Menunggu Persetujuan",
                        //       textAlign: AllMaterial.isDesktop
                        //           ? TextAlign.start
                        //           : TextAlign.center,
                        //       style: Theme.of(context)
                        //           .textTheme
                        //           .headlineSmall
                        //           ?.copyWith(
                        //             fontWeight: FontWeight.bold,
                        //           ),
                        //     ),
                        //     const SizedBox(height: 16),
                        //     EventThisWeekCard(
                        //       isLargeScreen: isLargeScreen,
                        //       events: DashboardAdminController.listEventPending,
                        //     ),
                        //   ],
                        // ),
                        Column(
                          crossAxisAlignment: isLargeScreen
                              ? CrossAxisAlignment.start
                              : CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 32),
                            Text(
                              "Histori Maintenance",
                              textAlign: AllMaterial.isDesktop
                                  ? TextAlign.start
                                  : TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            ActiveMaintenanceList(
                              maintenances: maintenances,
                              isLargeScreen: isLargeScreen,
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: isLargeScreen
                              ? CrossAxisAlignment.start
                              : CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 32),
                            Text(
                              "Audit Log",
                              textAlign: AllMaterial.isDesktop
                                  ? TextAlign.start
                                  : TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount:
                                  (rawLogs.length > 5 ? 5 : rawLogs.length),
                              itemBuilder: (context, index) {
                                if (maintenances.isEmpty) {
                                  return Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Center(
                                      child: Text(
                                        "Belum ada audit log",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: Colors.grey[600],
                                              fontStyle: FontStyle.italic,
                                            ),
                                      ),
                                    ),
                                  );
                                }
                                return AuditLogTile(
                                  audit: logs[index],
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        Text(
                          "Shortcut Aksi",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: CupertinoIcons.cube_box,
                              label: "Tambah Barang",
                              accentColor: Colors.teal,
                              onTap: () {
                                HomeController.pageName.value = "Barang";
                                HomeController.selectedBeforeAdd.value =
                                    HomeController.selectedIndex.value;
                                HomeController.openTambahDataBaru(
                                  isChanged: DataBarangController.hasChanged,
                                  items: ItemForm(
                                    controller: barangController,
                                  ),
                                  name: "Barang",
                                  onSave: () {
                                    // controller.saveAdminKlub();
                                  },
                                  onCancel: () {
                                    // controller.clearForm();
                                  },
                                );
                              },
                            ),
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: Icons.assignment_outlined,
                              label: "Peminjaman Aktif",
                              accentColor: Colors.green,
                              onTap: () {
                                HomeController.changePage(2);
                              },
                            ),
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: Icons.build_outlined,
                              label: "Laporan Maintenance",
                              accentColor: Colors.orange,
                              onTap: () {
                                HomeController.changePage(3);
                              },
                            ),
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: CupertinoIcons.delete_simple,
                              label: "Penghapusan Barang",
                              accentColor: Colors.red,
                              onTap: () {
                                HomeController.changePage(4);
                              },
                            ),
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: Icons.people_outline,
                              label: "Kelola Petugas",
                              accentColor: Colors.blue,
                              onTap: () {
                                HomeController.changePage(5);
                              },
                            ),
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: Icons.person_outline,
                              label: "Kelola Guru",
                              accentColor: Colors.purple,
                              onTap: () {
                                HomeController.changePage(6);
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color accentColor;
  final bool isLargeScreen;

  const _ShortcutCard({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isLargeScreen,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final cardBackground = accentColor.withOpacity(isDark ? 0.15 : 0.1);
    final iconBackground = accentColor.withOpacity(isDark ? 0.3 : 0.2);
    final iconColor = accentColor;

    final double iconContainerSize =
        AllMaterial.isDesktop ? (isLargeScreen ? 56 : 48) : 36;

    final double iconSize =
        AllMaterial.isDesktop ? (isLargeScreen ? 28 : 24) : 20;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: !AllMaterial.isDesktop
            ? 150
            : !isLargeScreen
                ? 200
                : 220,
        height: !AllMaterial.isDesktop
            ? null
            : !isLargeScreen
                ? 100
                : 120,
        decoration: BoxDecoration(
          color: cardBackground,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: iconContainerSize,
                height: iconContainerSize,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: iconSize,
                  ),
                ),
              ),
              SizedBox(width: isLargeScreen ? 16 : 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: AllMaterial.isDesktop ? null : 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LihatEventSelengkapnya extends StatelessWidget {
  final bool isLargeScreen;
  final String title;
  const LihatEventSelengkapnya({
    super.key,
    required this.title,
    required this.isLargeScreen,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final double cardWidth = isLargeScreen ? 240 : 200;

    return Material(
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          width: cardWidth,
          padding: EdgeInsets.all(isLargeScreen ? 16 : 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.colorPrimary.withOpacity(0.9),
                      AppColors.colorPrimary.withOpacity(0.6),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(
                  title.contains("Event")
                      ? Icons.grid_off_sharp
                      : Icons.alarm_off_sharp,
                ),
              ),
              SizedBox(height: 15),
              Text(
                textAlign: TextAlign.center,
                "Belum ada $title",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuditLogTile extends StatelessWidget {
  final AuditLog audit;

  const AuditLogTile({super.key, required this.audit});

  Color get actionColor {
    switch (audit.action) {
      case "INSERT":
        return Colors.green;
      case "UPDATE":
        return Colors.orange;
      case "DELETE":
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        elevation: 2,
        shadowColor: Colors.black12,
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          contentPadding: EdgeInsets.all(10),
          leading: Container(
            width: 50,
            height: 50,
            margin: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: actionColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              audit.action == "INSERT"
                  ? Icons.add
                  : audit.action == "UPDATE"
                      ? Icons.edit
                      : Icons.delete,
              color: actionColor,
            ),
          ),
          title: Text(
            "${audit.userName} melakukan ${audit.action} pada ${audit.userName}",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            "IP: ${audit.ipAddress}\n${DateFormat('dd MMM yyyy HH:mm').format(audit.createdAt ?? DateTime.now())}",
          ),
          onTap: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("Detail Perubahan"),
                content: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (audit.oldValues != null) ...[
                        const Text("Sebelumnya:",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(audit.oldValues?.status?.toString() ?? ""),
                        const SizedBox(height: 8),
                      ],
                      if (audit.newValues != null) ...[
                        const Text("Sesudah:",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(audit.newValues?.status?.toString() ?? ""),
                      ],
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Tutup"),
                  ),
                ],
              ),
            );
          },
          trailing: IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Detail Perubahan"),
                  content: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (audit.oldValues != null) ...[
                          const Text("Sebelumnya:",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(audit.oldValues?.status?.toString() ?? ""),
                          const SizedBox(height: 8),
                        ],
                        if (audit.newValues != null) ...[
                          const Text("Sesudah:",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(audit.newValues?.lokasi?.toString() ?? ""),
                        ],
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Tutup"),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class ActiveMaintenanceList extends StatelessWidget {
  final RxList<MaintenanceModel> maintenances;
  final bool isLargeScreen;

  const ActiveMaintenanceList({
    super.key,
    required this.maintenances,
    required this.isLargeScreen,
  });

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();
    final theme = Theme.of(context);

    return Obx(() {
      if (maintenances.isEmpty) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text(
              "Belum ada Histori Maintenance",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        );
      }

      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: isLargeScreen ? 230 : 210,
          minHeight: 180,
        ),
        child: Scrollbar(
          controller: scrollController,
          thumbVisibility: true,
          child: ListView.separated(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: maintenances.length,
            padding: const EdgeInsets.symmetric(vertical: 8),
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = maintenances[index];

              return ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isLargeScreen ? 260 : 220,
                  minWidth: 180,
                ),
                child: Material(
                  color: theme.cardColor,
                  elevation: 2,
                  shadowColor: Colors.black12,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(25),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: 350),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Header
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.itemName ?? "-",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleLarge
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: _statusColor(item.status)
                                                  .withOpacity(0.15),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              _statusText(item.status),
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                color:
                                                    _statusColor(item.status),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                      // Deskripsi masalah
                                      Text(
                                        "Masalah: ${item.issueDescription ?? '-'}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      const SizedBox(height: 8),

                                      // Deskripsi perbaikan
                                      if (item.repairDescription != null) ...[
                                        Text(
                                          "Perbaikan: ${item.repairDescription}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                        const SizedBox(height: 8),
                                      ],

                                      // Teknisi
                                      Row(
                                        children: [
                                          const Icon(Icons.engineering,
                                              size: 18),
                                          const SizedBox(width: 6),
                                          Text(
                                              "Teknisi: ${item.technician ?? '-'}"),
                                        ],
                                      ),
                                      const SizedBox(height: 6),

                                      // Tanggal mulai
                                      Row(
                                        children: [
                                          const Icon(Icons.calendar_today,
                                              size: 18),
                                          const SizedBox(width: 6),
                                          Text(
                                            "Mulai: ${item.startDate != null ? DateFormat('dd MMM yyyy').format(item.startDate!) : '-'}",
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),

                                      // Tanggal selesai
                                      Row(
                                        children: [
                                          const Icon(Icons.check_circle,
                                              size: 18),
                                          const SizedBox(width: 6),
                                          Text(
                                            "Selesai: ${item.endDate != null ? DateFormat('dd MMM yyyy').format(item.endDate!) : '-'}",
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),

                                      // Biaya
                                      if (item.cost != null) ...[
                                        Row(
                                          children: [
                                            const Icon(Icons.attach_money,
                                                size: 18),
                                            const SizedBox(width: 6),
                                            Text(
                                              "Biaya: Rp ${item.cost!.toStringAsFixed(0)}",
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                      ],

                                      const SizedBox(height: 16),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text("Tutup"),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nama barang + status badge
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item.itemName ?? "-",
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _statusColor(item.status)
                                      .withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _statusText(item.status ?? ""),
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: _statusColor(item.status),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Deskripsi singkat
                          Text(
                            item.issueDescription ?? "",
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.grey[700],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const SizedBox(height: 10),

                          // Teknisi (jika ada)
                          if (item.technician != null) ...[
                            Row(
                              children: [
                                const Icon(Icons.engineering,
                                    size: 16, color: Colors.grey),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    "Teknisi: ${item.technician}",
                                    style: theme.textTheme.bodySmall,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                          ],

                          // Tanggal mulai
                          Row(
                            children: [
                              const Icon(Icons.calendar_today,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                "Mulai: ${item.startDate != null ? DateFormat('dd MMM yyyy').format(item.startDate!) : '-'}",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),

                          const SizedBox(height: 6),

                          // Tanggal laporan
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                "Dilaporkan: ${DateFormat('dd MMM yyyy').format(item.createdAt ?? DateTime.now())}",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Biaya estimasi
                          if (item.cost != null) ...[
                            Text(
                              "Rp${item.cost?.toStringAsFixed(0)}",
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  Color _statusColor(String? status) {
    switch (status) {
      case 'reported':
        return Colors.redAccent;
      case 'in_progress':
        return Colors.orangeAccent;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.grey;
      default:
        return Colors.blueGrey;
    }
  }

  String _statusText(String? status) {
    switch (status) {
      case 'reported':
        return 'Dilaporkan';
      case 'in_progress':
        return 'Sedang Diperbaiki';
      case 'completed':
        return 'Selesai';
      case 'cancelled':
        return 'Dibatalkan';
      default:
        return status ?? "";
    }
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final RxInt value;
  final String change;
  final Color accentColor;
  final bool isLargeScreen;

  const _SummaryCard({
    required this.isLargeScreen,
    required this.icon,
    required this.title,
    required this.value,
    required this.change,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final cardBackground = accentColor.withOpacity(isDark ? 0.15 : 0.1);
    final iconBackground = accentColor.withOpacity(isDark ? 0.3 : 0.2);
    final iconColor = accentColor;

    final double iconContainerSize =
        AllMaterial.isDesktop ? (isLargeScreen ? 56 : 48) : 32;

    final double iconSize =
        AllMaterial.isDesktop ? (isLargeScreen ? 28 : 24) : 16;

    return Container(
      width: !AllMaterial.isDesktop
          ? 150
          : !isLargeScreen
              ? 200
              : 220,
      height: !AllMaterial.isDesktop
          ? null
          : !isLargeScreen
              ? 100
              : 120,
      decoration: BoxDecoration(
        color: cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: iconContainerSize,
              height: iconContainerSize,
              decoration: BoxDecoration(
                color: iconBackground,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: iconColor,
                  size: iconSize,
                ),
              ),
            ),
            SizedBox(width: isLargeScreen ? 16 : 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontSize: AllMaterial.isDesktop ? null : 10,
                      color: AllMaterial.themeMode.value == ThemeMode.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(
                    () => Text(
                      "${value.value}",
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: AllMaterial.isDesktop ? null : 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    change,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontSize: AllMaterial.isDesktop ? null : 10,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
