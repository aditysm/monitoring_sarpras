import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/laporan_maintenance_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';

import '../controllers/laporan_maintenance_controller.dart';

final controller = Get.put(LaporanMaintenanceController());

class LaporanMaintenanceView extends GetView<LaporanMaintenanceController> {
  const LaporanMaintenanceView({super.key});
  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 1024;

    return Scaffold(
      body: Obx(() {
        if (LaporanMaintenanceController.isLoading.value) {
          return Center(
            child: AppLoadingIndicator(
              showText: true,
              message: "Memuat data terbaru...",
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.symmetric(
              horizontal: 24, vertical: isLargeScreen ? 24 : 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: isLargeScreen
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              // ====== SUMMARY CARDS ======
              // ====== SUMMARY CARDS ======
              if (isLargeScreen)
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _SummaryCard(
                      icon: CupertinoIcons.doc_plaintext,
                      title: "Total Laporan",
                      value: LaporanMaintenanceController.totalLaporan,
                      accentColor: Colors.teal,
                      change: "Semua Maintenance",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.wrench,
                      title: "Sedang Dikerjakan",
                      value: LaporanMaintenanceController.totalSedangDikerjakan,
                      accentColor: Colors.orange,
                      change: "Dalam Perbaikan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.hammer,
                      title: "Dikerjakan",
                      value: LaporanMaintenanceController.totalDikerjakan,
                      accentColor: Colors.blue,
                      change: "Pernah Dikerjakan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.check_mark_circled,
                      title: "Selesai",
                      value: LaporanMaintenanceController.totalSelesai,
                      accentColor: Colors.green,
                      change: "Maintenance Tuntas",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.money_dollar,
                      title: "Total Biaya",
                      value: LaporanMaintenanceController.totalBiaya,
                      accentColor: Colors.purple,
                      change: "Akumulasi Pengeluaran",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.cube_box,
                      title: "Barang Tuntas",
                      value: LaporanMaintenanceController
                          .totalBarangPernahMaintenance,
                      accentColor: Colors.brown,
                      change: "Jumlah Barang",
                      isLargeScreen: isLargeScreen,
                    ),
                  ],
                )
              else
                SizedBox(
                  height: 90,
                  child: Scrollbar(
                    thumbVisibility: true,
                    controller: controller.horizontalController,
                    child: ListView(
                      controller: controller.horizontalController,
                      scrollDirection: Axis.horizontal,
                      children: [
                        _SummaryCard(
                          icon: CupertinoIcons.doc_plaintext,
                          title: "Total Laporan",
                          value: LaporanMaintenanceController.totalLaporan,
                          accentColor: Colors.teal,
                          change: "Semua Maintenance",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.wrench,
                          title: "Sedang Dikerjakan",
                          value: LaporanMaintenanceController
                              .totalSedangDikerjakan,
                          accentColor: Colors.orange,
                          change: "Dalam Perbaikan",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.hammer,
                          title: "Dikerjakan",
                          value: LaporanMaintenanceController.totalDikerjakan,
                          accentColor: Colors.blue,
                          change: "Pernah Dikerjakan",
                          isLargeScreen: isLargeScreen,
                        ),
                        _SummaryCard(
                          icon: CupertinoIcons.check_mark_circled,
                          title: "Selesai",
                          value: LaporanMaintenanceController.totalSelesai,
                          accentColor: Colors.green,
                          change: "Maintenance Tuntas",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.money_dollar,
                          title: "Total Biaya",
                          value: LaporanMaintenanceController.totalBiaya,
                          accentColor: Colors.purple,
                          change: "Akumulasi Pengeluaran",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.cube_box,
                          title: "Barang Tuntas",
                          value: LaporanMaintenanceController
                              .totalBarangPernahMaintenance,
                          accentColor: Colors.brown,
                          change: "Jumlah Barang",
                          isLargeScreen: isLargeScreen,
                        ),
                      ],
                    ),
                  ),
                ),

              SizedBox(height: isLargeScreen ? 24 : 14),

              // ====== TABLE ======
              Expanded(
                child: MasterTable<LaporanMaintenanceModel>(
                  onFilter: () {},
                  onResetFilter: () {},
                  countFilter: controller.countFilter,
                  isFilter: controller.isFilter,
                  isSearch: controller.isSearch,
                  currentPage: LaporanMaintenanceController.currentPage,
                  totalPage: LaporanMaintenanceController.pageCount,
                  totalRecord: LaporanMaintenanceController.recordCount,
                  onNextPage: () {
                    if (LaporanMaintenanceController.currentPage.value <
                        LaporanMaintenanceController.pageCount.value) {
                      LaporanMaintenanceController.currentPage.value++;
                    }
                  },
                  onPrevPage: () {
                    if (LaporanMaintenanceController.currentPage.value > 1) {
                      LaporanMaintenanceController.currentPage.value--;
                    }
                  },
                  selectedIndex: controller.selectedIndex,
                  onRowSelect: (index) =>
                      controller.selectedIndex.value = index,
                  title: 'Laporan Maintenance',
                  columns: isLargeScreen
                      ? [
                          'Nama Barang',
                          'Pelapor',
                          'Departemen',
                          'Tanggal Lapor',
                          'Tanggal Maintenance',
                          'Status',
                        ]
                      : [
                          'Nama Barang',
                          'Status',
                        ],
                  data: controller.isSearch.value || controller.isFilter.value
                      ? LaporanMaintenanceController.filteredLaporanMaintenance
                      : LaporanMaintenanceController.listAllLaporanMaintenance,
                  buildRowCells: (item, index) => isLargeScreen
                      ? [
                          Text(item.itemName ?? "-"),
                          Text(item.reportedByName ?? "-"),
                          Text(item.department ?? "-"),
                          Text(item.issueDate != null
                              ? "${item.issueDate!.day}/${item.issueDate!.month}/${item.issueDate!.year}"
                              : "-"),
                          Text(item.maintenanceDate != null
                              ? "${item.maintenanceDate!.day}/${item.maintenanceDate!.month}/${item.maintenanceDate!.year}"
                              : "-"),
                          Text(_statusText(item.status ?? "-")),
                        ]
                      : [
                          Text(item.itemName ?? "-"),
                          Text(item.status ?? "-"),
                        ],
                  onTap: (index) {
                    final data =
                        controller.isFilter.value || controller.isSearch.value
                            ? LaporanMaintenanceController
                                .filteredLaporanMaintenance
                            : LaporanMaintenanceController
                                .listAllLaporanMaintenance;

                    AllMaterial.openDetailDialog<LaporanMaintenanceModel>(
                      onEdit: null,
                      onDelete: null,
                      showAction: false,
                      currentPage: LaporanMaintenanceController.currentPage,
                      context: context,
                      index: index,
                      columns: [
                        'Nama Barang',
                        'Serial Number',
                        'Pelapor',
                        'Departemen',
                        'Tanggal Lapor',
                        'Tanggal Maintenance',
                        'Tanggal Selesai',
                        'Status',
                        'Deskripsi Masalah',
                        'Tindakan',
                        'Ditangani Oleh',
                        'Biaya',
                      ],
                      buildRowCells: (item, index) => [
                        Text(item.itemName ?? "-"),
                        Text(item.serialNumber ?? "-"),
                        Text(item.reportedByName ?? "-"),
                        Text(item.department ?? "-"),
                        Text(
                            item.issueDate?.toString().split(" ").first ?? "-"),
                        Text(
                            item.maintenanceDate?.toString().split(" ").first ??
                                "-"),
                        Text(item.completedDate?.toString().split(" ").first ??
                            "-"),
                        Text(_statusText(item.status ?? "-")),
                        Text(item.issueDescription ?? "-"),
                        Text(item.actionTaken ?? "-"),
                        Text(item.handledByName ?? "-"),
                        Text(item.cost != null ? "Rp ${item.cost}" : "-"),
                      ],
                      row: data[index],
                    );
                  },
                  showAction: false,
                  showFilter: true,
                  onSearch: (value) {
                    // controller.search(value ?? "");
                  },
                  onShare: () {},
                ),
              )
            ],
          ),
        );
      }),
    );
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
                child: Icon(icon, color: accentColor, size: iconSize),
              ),
            ),
            SizedBox(width: isLargeScreen ? 16 : 8),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontSize: HomeController.isLarge.value ? null : 10,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(
                    () => Text(
                      "${value.value}",
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: HomeController.isLarge.value ? null : 16,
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
                      fontSize: HomeController.isLarge.value ? null : 10,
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

String _statusText(String? status) {
  switch (status?.toLowerCase()) {
    case 'reported':
      return 'Dilaporkan';
    case 'in_progress':
      return 'Sedang Diperbaiki';
    case 'completed':
      return 'Selesai';
    case 'cancelled':
      return 'Dibatalkan';
    default:
      return status ?? "-";
  }
}
