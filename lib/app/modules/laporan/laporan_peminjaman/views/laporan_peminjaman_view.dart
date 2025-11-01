import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:sarpras_smeda/app/data/models/laporan_peminjaman_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';

import '../controllers/laporan_peminjaman_controller.dart';

final controller = Get.put(LaporanPeminjamanController());

class LaporanPeminjamanView extends GetView<LaporanPeminjamanController> {
  const LaporanPeminjamanView({super.key});

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 1024;

    return Scaffold(
      body: Obx(() {
        if (LaporanPeminjamanController.isLoading.value) {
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
                      value: LaporanPeminjamanController.totalBarangTersisa,
                      accentColor: Colors.teal,
                      change: "Semua Peminjaman",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.arrow_right_arrow_left,
                      title: "Barang Dipinjam",
                      value: LaporanPeminjamanController.totalBarangDipinjam,
                      accentColor: Colors.blue,
                      change: "Sedang Dipinjam",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.check_mark_circled,
                      title: "Barang Dikembalikan",
                      value:
                          LaporanPeminjamanController.totalBarangDikembalikan,
                      accentColor: Colors.green,
                      change: "Sudah Kembali",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.time,
                      title: "Barang Terlambat",
                      value: LaporanPeminjamanController.totalBarangTerlambat,
                      accentColor: Colors.purple,
                      change: "Belum Dikembalikan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.exclamationmark_triangle,
                      title: "Barang Rusak",
                      value: LaporanPeminjamanController.totalBarangRusak,
                      accentColor: Colors.orange,
                      change: "Butuh Perbaikan",
                      isLargeScreen: isLargeScreen,
                    ),
                    _SummaryCard(
                      icon: CupertinoIcons.trash,
                      title: "Barang Hilang",
                      value: LaporanPeminjamanController.totalBarangHilang,
                      accentColor: Colors.red,
                      change: "Tidak Ditemukan",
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
                          value: LaporanPeminjamanController.totalBarangTersisa,
                          accentColor: Colors.teal,
                          change: "Semua Peminjaman",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.arrow_right_arrow_left,
                          title: "Barang Dipinjam",
                          value:
                              LaporanPeminjamanController.totalBarangDipinjam,
                          accentColor: Colors.blue,
                          change: "Sedang Dipinjam",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.check_mark_circled,
                          title: "Barang Dikembalikan",
                          value: LaporanPeminjamanController
                              .totalBarangDikembalikan,
                          accentColor: Colors.green,
                          change: "Sudah Kembali",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.time,
                          title: "Barang Terlambat",
                          value:
                              LaporanPeminjamanController.totalBarangTerlambat,
                          accentColor: Colors.purple,
                          change: "Belum Dikembalikan",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.exclamationmark_triangle,
                          title: "Barang Rusak",
                          value: LaporanPeminjamanController.totalBarangRusak,
                          accentColor: Colors.orange,
                          change: "Butuh Perbaikan",
                          isLargeScreen: isLargeScreen,
                        ),
                        const SizedBox(width: 12),
                        _SummaryCard(
                          icon: CupertinoIcons.trash,
                          title: "Barang Hilang",
                          value: LaporanPeminjamanController.totalBarangHilang,
                          accentColor: Colors.red,
                          change: "Tidak Ditemukan",
                          isLargeScreen: isLargeScreen,
                        ),
                      ],
                    ),
                  ),
                ),

              SizedBox(height: isLargeScreen ? 24 : 14),

              // ====== TABLE ======
              Expanded(
                child: MasterTable<LaporanPeminjamanModel>(
                  onFilter: () {},
                  onResetFilter: () {},
                  countFilter: controller.countFilter,
                  isFilter: controller.isFilter,
                  isSearch: controller.isSearch,
                  currentPage: LaporanPeminjamanController.currentPage,
                  totalPage: LaporanPeminjamanController.pageCount,
                  totalRecord: LaporanPeminjamanController.recordCount,
                  onNextPage: () {
                    if (LaporanPeminjamanController.currentPage.value <
                        LaporanPeminjamanController.pageCount.value) {
                      LaporanPeminjamanController.currentPage.value++;
                    }
                  },
                  onPrevPage: () {
                    if (LaporanPeminjamanController.currentPage.value > 1) {
                      LaporanPeminjamanController.currentPage.value--;
                    }
                  },
                  selectedIndex: controller.selectedIndex,
                  onRowSelect: (index) =>
                      controller.selectedIndex.value = index,
                  title: 'Laporan Peminjaman',
                  columns: isLargeScreen
                      ? [
                          'Nama Barang',
                          'Peminjam',
                          'Departemen',
                          'Tanggal Pinjam',
                          'Tanggal Kembali',
                          'Status',
                        ]
                      : [
                          'Nama Barang',
                          'Status',
                        ],
                  data: controller.isSearch.value || controller.isFilter.value
                      ? LaporanPeminjamanController.filteredLaporanPeminjaman
                      : LaporanPeminjamanController.listAllLaporanPeminjaman,
                  buildRowCells: (item, index) => isLargeScreen
                      ? [
                          Text(item.itemName ?? "-"),
                          Text(item.borrowerName ?? "-"),
                          Text(item.department ?? "-"),
                          Text(item.borrowDate != null
                              ? "${item.borrowDate!.day}/${item.borrowDate!.month}/${item.borrowDate!.year}"
                              : "-"),
                          Text(item.expectedReturnDate != null
                              ? "${item.expectedReturnDate!.day}/${item.expectedReturnDate!.month}/${item.expectedReturnDate!.year}"
                              : "-"),
                          Text(_statusText(item.status ?? "-")),
                        ]
                      : [
                          Text(item.itemName ?? "-"),
                          Text(item.status ?? "-"),
                        ],
                  onTap: (index) {
                    final data = controller.isFilter.value ||
                            controller.isSearch.value
                        ? LaporanPeminjamanController.filteredLaporanPeminjaman
                        : LaporanPeminjamanController.listAllLaporanPeminjaman;

                    AllMaterial.openDetailDialog<LaporanPeminjamanModel>(
                      onEdit: null,
                      onDelete: null,
                      showAction: false,
                      currentPage: LaporanPeminjamanController.currentPage,
                      context: context,
                      index: index,
                      columns: [
                        'Nama Barang',
                        'Serial Number',
                        'Jumlah',
                        'Peminjam',
                        'Departemen',
                        'Tanggal Pinjam',
                        'Rencana Kembali',
                        'Tanggal Kembali',
                        'Status',
                        'Keperluan',
                        'Disetujui Oleh',
                      ],
                      buildRowCells: (item, index) => [
                        Text(item.itemName ?? "-"),
                        Text(item.serialNumber ?? "-"),
                        Text(item.jumlah?.toString() ?? "-"),
                        Text(item.borrowerName ?? "-"),
                        Text(item.department ?? "-"),
                        Text(item.borrowDate?.toString().split(" ").first ??
                            "-"),
                        Text(item.expectedReturnDate
                                ?.toString()
                                .split(" ")
                                .first ??
                            "-"),
                        Text(item.actualReturnDate
                                ?.toString()
                                .split(" ")
                                .first ??
                            "-"),
                        Text(_statusText(item.status ?? "-")),
                        Text(item.purpose ?? "-"),
                        Text(item.approvedByName ?? "-"),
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

String _statusText(String? status) {
  switch (status?.toLowerCase()) {
    case 'approved':
      return 'Disetujui';
    case 'pending':
      return 'Menunggu';
    case 'rejected':
      return 'Ditolak';
    case 'returned':
      return 'Dikembalikan';
    case 'overdue':
      return 'Terlambat';
    default:
      return status ?? "-";
  }
}
