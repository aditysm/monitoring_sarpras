import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/data/models/audit_log_model.dart';
import 'package:sarpras_smeda/app/data/models/maintenance_model.dart';
import 'package:sarpras_smeda/app/data/models/peminjaman_model.dart';
import 'package:sarpras_smeda/app/modules/menu/dashboard_admin/views/dashboard_admin_view.dart';
import 'package:sarpras_smeda/app/modules/menu/maintenance/controllers/maintenance_controller.dart';
import 'package:sarpras_smeda/app/modules/menu/maintenance/views/maintenance_view.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_colors.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';

import '../controllers/dashboard_petugas_controller.dart';

final controller = Get.put(DashboardPetugasController());
final maintenanceController = Get.put(MaintenanceController());

class DashboardPetugasView extends GetView<DashboardPetugasController> {
  const DashboardPetugasView({super.key});
  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 1024;
    RxList<PeminjamanModel> borrows = <PeminjamanModel>[].obs;

    final List<Map<String, dynamic>> rawBorrows = [
      {
        "id": 1,
        "item_id": 101,
        "item_name": "Proyektor Epson XGA",
        "borrower_id": 201,
        "borrower_name": "Guru A",
        "purpose": "Ingin meminjam untuk presentasi kelas.",
        "status": "pending",
        "approved_by": null,
        "borrow_date": "2025-09-10",
        "expected_return_date": "2025-09-12",
        "actual_return_date": null,
        "created_at": "2025-09-10 08:00:00",
        "item_photo": "assets/images/proyektor.jpg"
      },
      {
        "id": 2,
        "item_id": 102,
        "item_name": "Laptop Dell Latitude",
        "borrower_id": 202,
        "borrower_name": "Guru B",
        "purpose": "Butuh laptop untuk ujian online.",
        "status": "pending",
        "approved_by": null,
        "borrow_date": "2025-09-10",
        "expected_return_date": "2025-09-12",
        "actual_return_date": null,
        "created_at": "2025-09-10 09:15:00",
        "item_photo": "assets/images/laptop.jpg"
      },
      {
        "id": 3,
        "item_id": 103,
        "item_name": "Speaker Aktif Yamaha",
        "borrower_id": 203,
        "borrower_name": "Guru C",
        "purpose": "Butuh speaker untuk acara sekolah.",
        "status": "pending",
        "approved_by": null,
        "borrow_date": "2025-09-10",
        "expected_return_date": "2025-09-12",
        "actual_return_date": null,
        "created_at": "2025-09-10 10:30:00",
        "item_photo": "assets/images/speaker.jpg"
      },
      {
        "id": 4,
        "item_id": 104,
        "item_name": "Printer Canon LBP6030",
        "borrower_id": 204,
        "borrower_name": "Petugas D",
        "purpose": "Butuh printer untuk cetak laporan.",
        "status": "pending",
        "approved_by": null,
        "borrow_date": "2025-09-10",
        "expected_return_date": "2025-09-12",
        "actual_return_date": null,
        "created_at": "2025-09-10 11:45:00",
        "item_photo": "assets/images/printer.jpg"
      },
      {
        "id": 5,
        "item_id": 105,
        "item_name": "Kamera Canon EOS",
        "borrower_id": 205,
        "borrower_name": "Guru E",
        "purpose": "Butuh kamera untuk dokumentasi kegiatan OSIS.",
        "status": "pending",
        "approved_by": null,
        "borrow_date": "2025-09-10",
        "expected_return_date": "2025-09-12",
        "actual_return_date": null,
        "created_at": "2025-09-10 12:30:00",
        "item_photo": "assets/images/kamera.jpg"
      }
    ];

    borrows.value = rawBorrows.map((e) => PeminjamanModel.fromJson(e)).toList();

    RxList<MaintenanceModel> maintenances = <MaintenanceModel>[].obs;

    var rawMaintenances = [
      {
        "id": 1,
        "item_id": 5001,
        "item_name": "Proyektor Epson XGA",
        "item_photo": "assets/images/proyektor_rusak.jpg",
        "reported_by": 101,
        "reported_by_name": "Guru A",
        "issue_description":
            "Lampu proyektor mati total, tidak bisa digunakan.",
        "repair_description": null,
        "cost": null,
        "status": "reported",
        "technician": null,
        "start_date": null,
        "end_date": null,
        "created_at": "2025-09-08 09:15:00"
      },
      {
        "id": 2,
        "item_id": 5002,
        "item_name": "Laptop Dell Latitude",
        "reported_by": 102,
        "reported_by_name": "Petugas B",
        "item_photo": "assets/images/laptop_rusak.jpg",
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
        "item_photo": null,
        "item_name": "Speaker Aktif Yamaha",
        "reported_by": 103,
        "reported_by_name": "Guru C",
        "issue_description": "Suara pecah saat volume tinggi.",
        "repair_description": null,
        "cost": null,
        "status": "reported",
        "technician": null,
        "start_date": null,
        "end_date": null,
        "created_at": "2025-09-05 08:45:00"
      },
      {
        "id": 4,
        "item_id": 5004,
        "item_name": "Printer Canon LBP6030",
        "item_photo": "assets/images/printer_rusak.jpg",
        "reported_by": 104,
        "reported_by_name": "Petugas D",
        "issue_description": "Kertas sering macet.",
        "repair_description": null,
        "cost": null,
        "status": "reported",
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
              if (DashboardPetugasController.isLoading.value) {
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
                if (DashboardPetugasController.isLoading.value) {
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
                              value: DashboardPetugasController.totalBarang,
                              accentColor: Colors.teal,
                              change: "Aset Terdata",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.check_mark_circled,
                              title: "Barang Baik",
                              value: DashboardPetugasController.totalBarangBaik,
                              accentColor: Colors.green,
                              change: "Layak Pakai",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.exclamationmark_triangle,
                              title: "Barang Rusak",
                              value:
                                  DashboardPetugasController.totalBarangRusak,
                              accentColor: Colors.orange,
                              change: "Butuh Perbaikan",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.wrench,
                              title: "Maintenance",
                              value: DashboardPetugasController
                                  .totalBarangMaintenance,
                              accentColor: Colors.brown,
                              change: "Sedang Diperbaiki",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.doc_plaintext,
                              title: "Peminjaman Aktif",
                              value: DashboardPetugasController
                                  .totalPeminjamanAktif,
                              accentColor: Colors.blue,
                              change: "Barang Dipinjam",
                              isLargeScreen: isLargeScreen,
                            ),
                            _SummaryCard(
                              icon: CupertinoIcons.time,
                              title: "Peminjaman Terlambat",
                              value: DashboardPetugasController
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
                        //       events: DashboardPetugasController.listEventPending,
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
                              "Maintenance Menunggu Persetujuan",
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
                              "Peminjaman Menunggu Persetujuan",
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
                            ActiveBorrowsList(
                              borrows: borrows,
                              isLargeScreen: isLargeScreen,
                            )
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
                              icon: Icons.assignment_outlined,
                              label: "Peminjaman Aktif",
                              accentColor: Colors.teal,
                              onTap: () {
                                // HomeController.openTambahDataBaru(
                                //   items: BarangForm(controller: barangController),
                                //   name: "Barang",
                                //   onSave: () => barangController.saveBarang(),
                                //   onCancel: () => barangController.clearForm(),
                                //   isChanged: BarangController.hasChanged,
                                // );
                                // barangController.selectedIndex.value = -1;
                                HomeController.changePage(2);
                              },
                            ),
                            _ShortcutCard(
                              isLargeScreen: isLargeScreen,
                              icon: Icons.build_circle_outlined,
                              label: "Tambah Maintenance",
                              accentColor: Colors.green,
                              onTap: () {
                                HomeController.pageName.value = "Maintenance";
                                HomeController.selectedBeforeAdd.value =
                                    HomeController.selectedIndex.value;
                                HomeController.openTambahDataBaru(
                                  items: MaintenanceForm(
                                    controller: maintenanceController,
                                  ),
                                  name: "Maintenance",
                                  onSave: () {
                                    // controller.saveMaintenance();
                                  },
                                  onCancel: () {
                                    // controller.clearForm();
                                  },
                                );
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
      // Filter hanya menunggu persetujuan
      final pendingList =
          maintenances.where((m) => m.status == 'reported').toList();

      if (pendingList.isEmpty) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text(
              "Belum ada Maintenance Menunggu Persetujuan",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        );
      }

      const double imageHeight = 120;

      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: isLargeScreen ? 300 : 290,
          minHeight: 180,
        ),
        child: Scrollbar(
          controller: scrollController,
          thumbVisibility: true,
          child: ListView.separated(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: pendingList.length,
            padding: const EdgeInsets.symmetric(vertical: 8),
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = pendingList[index];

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

                                      // Dilaporkan oleh
                                      Text(
                                        "Dilaporkan oleh: ${item.reportedByName ?? '-'}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      const SizedBox(height: 8),

                                      // Deskripsi masalah
                                      Text(
                                        "Masalah: ${item.issueDescription ?? '-'}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      const SizedBox(height: 12),

                                      // Tombol Terima/Tolak
                                      if (item.status == 'reported' &&
                                          !AllMaterial.isGuru) ...[
                                        const SizedBox(height: 12),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.redAccent),
                                              onPressed: () {
                                                // TODO: aksi tolak
                                                Navigator.pop(context);
                                              },
                                              child: const Text("Tolak"),
                                            ),
                                            const SizedBox(width: 10),
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.green),
                                              onPressed: () {
                                                // TODO: aksi terima
                                                Navigator.pop(context);
                                              },
                                              child: const Text("Terima"),
                                            ),
                                          ],
                                        ),
                                      ],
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: (item.itemPhoto != null &&
                                    item.itemPhoto!.isNotEmpty)
                                ? Stack(
                                    children: [
                                      Image.asset(
                                        item.itemPhoto!,
                                        height: imageHeight,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            _placeholder(imageHeight, theme),
                                      ),
                                      Container(
                                        height: imageHeight,
                                        decoration: BoxDecoration(
                                          color: Colors.black26,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                    ],
                                  )
                                : _placeholder(imageHeight, theme),
                          ),
                          const SizedBox(height: 8),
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
                                  _statusText(item.status),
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

                          SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.person,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                "Dilaporkan Oleh: ${item.reportedByName ?? ""}",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                "Pada: ${DateFormat('dd MMM yyyy').format(item.createdAt ?? DateTime.now())}",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                          const Spacer(),
                          if (item.cost != null) ...[
                            Text(
                              "Rp${item.cost?.toStringAsFixed(0)}",
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ]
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

  Widget _placeholder(double height, ThemeData theme) {
    return Container(
      height: height,
      width: double.infinity,
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.broken_image, size: 40, color: theme.iconTheme.color),
      ),
    );
  }

  Color _statusColor(String? status) {
    switch (status) {
      case 'reported':
        return Colors.orangeAccent;
      case 'in_progress':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.redAccent;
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

class ActiveBorrowsList extends StatelessWidget {
  final RxList<PeminjamanModel> borrows;
  final bool isLargeScreen;

  const ActiveBorrowsList({
    super.key,
    required this.borrows,
    required this.isLargeScreen,
  });

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();
    final theme = Theme.of(context);

    return Obx(() {
      final pendingList = borrows.where((b) => b.status == 'pending').toList();

      if (pendingList.isEmpty) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text(
              "Belum ada Peminjaman Menunggu Persetujuan",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        );
      }

      const double imageHeight = 120;

      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: isLargeScreen ? 300 : 290,
          minHeight: 180,
        ),
        child: Scrollbar(
          controller: scrollController,
          thumbVisibility: true,
          child: ListView.separated(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: pendingList.length,
            padding: const EdgeInsets.symmetric(vertical: 8),
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = pendingList[index];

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
                                borderRadius: BorderRadius.circular(16)),
                            child: Padding(
                              padding: const EdgeInsets.all(25),
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxWidth: 350),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              color: _statusColor(item.status),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),

                                    // Dilaporkan oleh
                                    Text(
                                      "Dipinjam oleh: ${item.borrowerName}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                    const SizedBox(height: 8),

                                    // Deskripsi peminjaman
                                    Text(
                                      "Tujuan: ${item.purpose ?? '-'}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                    const SizedBox(height: 16),

                                    // Tombol Terima / Tolak
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  Colors.redAccent),
                                          onPressed: () {
                                            // TODO: aksi Tolak
                                            Navigator.pop(context);
                                          },
                                          child: const Text("Tolak"),
                                        ),
                                        const SizedBox(width: 10),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.green),
                                          onPressed: () {
                                            // TODO: aksi Terima
                                            Navigator.pop(context);
                                          },
                                          child: const Text("Terima"),
                                        ),
                                      ],
                                    ),
                                  ],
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: (item.itemPhoto != null &&
                                    item.itemPhoto!.isNotEmpty)
                                ? Stack(
                                    children: [
                                      Image.asset(
                                        item.itemPhoto!,
                                        height: imageHeight,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            _placeholder(imageHeight, theme),
                                      ),
                                      Container(
                                        height: imageHeight,
                                        decoration: BoxDecoration(
                                          color: Colors.black26,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                    ],
                                  )
                                : _placeholder(imageHeight, theme),
                          ),
                          const SizedBox(height: 8),
                          // Nama barang + status badge
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item.itemName ?? "-",
                                  style: theme.textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.bold),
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
                                  _statusText(item.status),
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
                          Text(
                            item.purpose ?? "",
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: Colors.grey[700]),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.person,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                "Dipinjam Oleh: ${item.borrowerName}",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                "Pada: ${DateFormat('dd MMM yyyy').format(item.createdAt ?? DateTime.now())}",
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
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

  Widget _placeholder(double height, ThemeData theme) {
    return Container(
      height: height,
      width: double.infinity,
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.broken_image, size: 40, color: theme.iconTheme.color),
      ),
    );
  }

  Color _statusColor(String? status) {
    switch (status) {
      case 'pending':
        return Colors.orangeAccent;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.redAccent;
      default:
        return Colors.blueGrey;
    }
  }

  String _statusText(String? status) {
    switch (status) {
      case 'pending':
        return 'Menunggu';
      case 'approved':
        return 'Disetujui';
      case 'rejected':
        return 'Ditolak';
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
