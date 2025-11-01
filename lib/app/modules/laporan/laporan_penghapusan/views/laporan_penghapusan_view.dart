import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/laporan_penghapusan_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';

import '../../../../utils/master_table.dart';
import '../controllers/laporan_penghapusan_controller.dart';

final controller = Get.put(LaporanPenghapusanController());

class LaporanPenghapusanView extends GetView<LaporanPenghapusanController> {
  const LaporanPenghapusanView({super.key});
  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 1024;

    return Scaffold(
      body: Obx(() {
        if (LaporanPenghapusanController.isLoading.value) {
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

              if (isLargeScreen)
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    _SummaryCard(
                      icon: CupertinoIcons.doc_plaintext,
                      title: "Total Laporan",
                      value: LaporanPenghapusanController.totalLaporan,
                      accentColor: Colors.teal,
                      change: "Semua Penghapusan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.cube_box,
                      title: "Barang Tersisa",
                      value: LaporanPenghapusanController.totalBarangTersisa,
                      accentColor: Colors.indigo,
                      change: "Masih Ada",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.trash,
                      title: "Barang Dihapus",
                      value: LaporanPenghapusanController.totalBarangDihapus,
                      accentColor: Colors.blue,
                      change: "Sudah Dihapus",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.exclamationmark_triangle,
                      title: "Barang Rusak",
                      value: LaporanPenghapusanController.totalBarangRusak,
                      accentColor: Colors.orange,
                      change: "Butuh Penghapusan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.xmark_octagon,
                      title: "Barang Hilang",
                      value: LaporanPenghapusanController.totalBarangHilang,
                      accentColor: Colors.red,
                      change: "Tidak Ditemukan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.time,
                      title: "Barang Kadaluarsa",
                      value: LaporanPenghapusanController.totalBarangKadaluarsa,
                      accentColor: Colors.purple,
                      change: "Tidak Layak Pakai",
                      isLargeScreen: isLargeScreen,
                    ),
                  ],
                )
              else
                SizedBox(
                  height: 90,
                  child: Scrollbar(
                    controller: controller.horizontalController,
                    thumbVisibility: true,
                    child: ListView(
                      controller: controller.horizontalController,
                      scrollDirection: Axis.horizontal,
                      children: [
                        _SummaryCard(
                          icon: CupertinoIcons.doc_text,
                          title: "Total Laporan",
                          value: LaporanPenghapusanController.totalLaporan,
                          accentColor: Colors.indigo,
                          change: "Semua Transaksi",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.cube_box,
                          title: "Barang Tersisa",
                          value:
                              LaporanPenghapusanController.totalBarangTersisa,
                          accentColor: Colors.teal,
                          change: "Masih Ada",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.trash,
                          title: "Barang Dihapus",
                          value:
                              LaporanPenghapusanController.totalBarangDihapus,
                          accentColor: Colors.blue,
                          change: "Sudah Dihapus",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.exclamationmark_triangle,
                          title: "Barang Rusak",
                          value: LaporanPenghapusanController.totalBarangRusak,
                          accentColor: Colors.orange,
                          change: "Butuh Penghapusan",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.xmark_octagon,
                          title: "Barang Hilang",
                          value: LaporanPenghapusanController.totalBarangHilang,
                          accentColor: Colors.red,
                          change: "Tidak Ditemukan",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.time,
                          title: "Barang Kadaluarsa",
                          value: LaporanPenghapusanController
                              .totalBarangKadaluarsa,
                          accentColor: Colors.purple,
                          change: "Tidak Layak Pakai",
                          isLargeScreen: isLargeScreen,
                        ),
                      ],
                    ),
                  ),
                ),
              SizedBox(height: isLargeScreen ? 24 : 14),

              // ====== TABLE ======
              Expanded(
                child: MasterTable<LaporanPenghapusanModel>(
                  onFilter: () {},
                  onResetFilter: () {},
                  countFilter: controller.countFilter,
                  isFilter: controller.isFilter,
                  isSearch: controller.isSearch,
                  currentPage: LaporanPenghapusanController.currentPage,
                  totalPage: LaporanPenghapusanController.pageCount,
                  totalRecord: LaporanPenghapusanController.recordCount,
                  onNextPage: () {
                    if (LaporanPenghapusanController.currentPage.value <
                        LaporanPenghapusanController.pageCount.value) {
                      LaporanPenghapusanController.currentPage.value++;
                    }
                  },
                  onPrevPage: () {
                    if (LaporanPenghapusanController.currentPage.value > 1) {
                      LaporanPenghapusanController.currentPage.value--;
                    }
                  },
                  selectedIndex: controller.selectedIndex,
                  onRowSelect: (index) =>
                      controller.selectedIndex.value = index,
                  title: 'Laporan Penghapusan',
                  columns: isLargeScreen
                      ? [
                          'Nama Barang',
                          'Serial Number',
                          'Departemen',
                          'Tanggal Hapus',
                          'Alasan',
                          'Status',
                        ]
                      : [
                          'Nama Barang',
                          'Status',
                        ],
                  data: controller.isSearch.value || controller.isFilter.value
                      ? LaporanPenghapusanController.filteredLaporanPenghapusan
                      : LaporanPenghapusanController.listAllLaporanPenghapusan,
                  buildRowCells: (item, index) => isLargeScreen
                      ? [
                          Text(item.itemName ?? "-"),
                          Text(item.serialNumber ?? "-"),
                          Text(item.department ?? "-"),
                          Text(item.deletionDate != null
                              ? "${item.deletionDate!.day}/${item.deletionDate!.month}/${item.deletionDate!.year}"
                              : "-"),
                          Text(item.reason ?? "-"),
                          Text(item.status ?? "-"),
                        ]
                      : [
                          Text(item.itemName ?? "-"),
                          Text(item.status ?? "-"),
                        ],
                  onTap: (index) {
                    final data =
                        controller.isFilter.value || controller.isSearch.value
                            ? LaporanPenghapusanController
                                .filteredLaporanPenghapusan
                            : LaporanPenghapusanController
                                .listAllLaporanPenghapusan;

                    AllMaterial.openDetailDialog<LaporanPenghapusanModel>(
                      onEdit: null,
                      onDelete: null,
                      showAction: false,
                      currentPage: LaporanPenghapusanController.currentPage,
                      context: context,
                      index: index,
                      columns: [
                        'Nama Barang',
                        'Serial Number',
                        'Departemen',
                        'Tanggal Hapus',
                        'Alasan',
                        'Dihapus Oleh',
                        'Disetujui Oleh',
                        'Status',
                      ],
                      buildRowCells: (item, index) => [
                        Text(item.itemName ?? "-"),
                        Text(item.serialNumber ?? "-"),
                        Text(item.department ?? "-"),
                        Text(item.deletionDate?.toString().split(" ").first ??
                            "-"),
                        Text(item.reason ?? "-"),
                        Text(item.deletedByName ?? "-"),
                        Text(item.approvedByName ?? "-"),
                        Text(item.status ?? "-"),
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
              ),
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
