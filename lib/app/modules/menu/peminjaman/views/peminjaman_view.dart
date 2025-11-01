import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/data/models/filter_item_model.dart';
import 'package:sarpras_smeda/app/data/models/peminjaman_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';
import 'package:sarpras_smeda/app/utils/status_badge.dart';

import '../controllers/peminjaman_controller.dart';

final controller = Get.put(PeminjamanController());

class PeminjamanView extends GetView<PeminjamanController> {
  const PeminjamanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final tabs = <String>[
        'Semua',
        'Pending',
        'Disetujui',
        'Ditolak',
        'Dikembalikan',
        'Terlambat',
      ].obs;
      final isSmall = MediaQuery.of(context).size.width < 950;
      final theme = Theme.of(context);

      return DefaultTabController(
        length: tabs.length,
        child: Builder(
          builder: (context) {
            final TabController tabCtrl = DefaultTabController.of(context);

            tabCtrl.addListener(() {
              if (!tabCtrl.indexIsChanging) {
                controller.currentTab.value = tabs[tabCtrl.index];
                if (controller.isSearch.value || controller.isFilter.value) {
                  controller.resetFilterEvent();
                  controller.searchController.clear();
                  controller.searchQuery.value = "";
                }
              }
            });

            return Scaffold(
              appBar: AppBar(
                elevation: 0,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(
                      isSmall ? kToolbarHeight + 5 : kToolbarHeight - 40),
                  child: Obx(
                    () {
                      if (PeminjamanController.isLoading.value &&
                          PeminjamanController.isLoadingFirst.value) {
                        return SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: isSmall
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  (AllMaterial.isDesktop)
                                      ? SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: _buildActions(
                                                isSmall, theme, context),
                                          ),
                                        )
                                      : Row(
                                          children: _buildActions(
                                              isSmall, theme, context),
                                        ),
                                  const SizedBox(height: 5),
                                  TabBar(
                                    isScrollable: true,
                                    tabAlignment: TabAlignment.start,
                                    indicatorColor:
                                        Theme.of(context).colorScheme.primary,
                                    tabs:
                                        tabs.map((t) => Tab(text: t)).toList(),
                                    dividerColor:
                                        theme.dividerColor.withOpacity(0.4),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  TabBar(
                                    isScrollable: true,
                                    tabAlignment: TabAlignment.start,
                                    indicatorColor:
                                        Theme.of(context).colorScheme.primary,
                                    tabs:
                                        tabs.map((t) => Tab(text: t)).toList(),
                                    dividerColor:
                                        theme.dividerColor.withOpacity(0.4),
                                  ),
                                  Row(
                                    children:
                                        _buildActions(isSmall, theme, context),
                                  ),
                                ],
                              ),
                      );
                    },
                  ),
                ),
              ),
              body: Obx(
                () {
                  if (PeminjamanController.isLoading.value &&
                      PeminjamanController.isLoadingFirst.value) {
                    return Container(
                      alignment: Alignment.center,
                      height: Get.height,
                      child: AppLoadingIndicator(
                        showText: true,
                        message: "Memuat data terbaru...",
                      ),
                    );
                  }
                  return FutureBuilder(
                    future: null,
                    // PertandinganMultiEventJuriController
                    //         .isLoadingFirst.value
                    //     ? null
                    //     : PertandinganMultiEventJuriController.getAllEvents(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return AppLoadingIndicator(showText: true);
                      } else {
                        return TabBarView(
                          children: tabs.map(
                            (tab) {
                              return Obx(
                                () {
                                  final filtered =
                                      controller.filteredPeminjamanPage;

                                  //  controller.isSearch.value ||
                                  //         controller.isFilter.value
                                  //     ? PertandinganMultiEventJuriController
                                  //         .filteredEvent
                                  //     : controller.filteredEvents;
                                  if (filtered.isEmpty) {
                                    return Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.assignment_returned,
                                              size: 80,
                                              color: theme.colorScheme.onSurface
                                                  .withOpacity(0.2)),
                                          const SizedBox(height: 12),
                                          Text(
                                            controller.isFilter.value ||
                                                    controller.isSearch.value
                                                ? "Data tidak ditemukan"
                                                : "Belum ada peminjaman",
                                            style: theme.textTheme.titleMedium
                                                ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: theme
                                                        .colorScheme.onSurface
                                                        .withOpacity(0.7)),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            "Klik tombol '+ Tambah' untuk membuat peminjaman baru.",
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                                    color: theme
                                                        .colorScheme.onSurface
                                                        .withOpacity(0.6)),
                                          ),
                                        ],
                                      ),
                                    );
                                  } else {
                                    return SingleChildScrollView(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Wrap(
                                          spacing: 16,
                                          runSpacing: 16,
                                          children: List.generate(
                                            filtered.length,
                                            (index) {
                                              return LayoutBuilder(builder:
                                                  (context, constraints) {
                                                final isSmallScreen =
                                                    constraints.maxWidth < 600;
                                                return ConstrainedBox(
                                                  constraints: BoxConstraints(
                                                      maxWidth: isSmallScreen
                                                          ? Get.width
                                                          : Get.width / 4),
                                                  child: PeminjamanItem(
                                                    item: filtered[index],
                                                  ),
                                                );
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              );
                            },
                          ).toList(),
                        );
                      }
                    },
                  );
                },
              ),
              // Obx(() {
              //   final filtered = controller.filteredPeminjamanPage;

              //   return SingleChildScrollView(
              //     padding: const EdgeInsets.all(16),
              //     child: Wrap(
              //       spacing: 16,
              //       runSpacing: 16,
              //       children: List.generate(filtered.length, (index) {
              //         return ConstrainedBox(
              //           constraints: BoxConstraints(
              //               maxWidth: isSmall ? Get.width : Get.width / 4),
              //           child: PeminjamanItem(item: filtered[index]),
              //         );
              //       }),
              //     ),
              //   );
              // }),
            );
          },
        ),
      );
    });
  }
}

class PeminjamanItem extends StatelessWidget {
  final PeminjamanModel item;
  const PeminjamanItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      shadowColor: Colors.black12,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 400),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(item.itemName ?? "",
                                  style: theme.textTheme.titleLarge
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                color:
                                    _statusColor(item.status).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                _statusText(item.status),
                                style: TextStyle(
                                    color: _statusColor(item.status),
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildDetailRow(
                            "Peminjam", "Nama Guru ${item.borrowerId}"),
                        _buildDetailRow("Tujuan", item.purpose ?? "-"),
                        _buildDetailRow(
                            "Tanggal Pinjam",
                            item.borrowDate != null
                                ? item.borrowDate?.toTanggalIndonesia
                                : "-"),
                        _buildDetailRow(
                            "Batas Kembali",
                            item.expectedReturnDate != null
                                ? item.expectedReturnDate?.toTanggalIndonesia
                                : "-"),
                        if (item.actualReturnDate != null)
                          _buildDetailRow("Tanggal Kembali",
                              item.actualReturnDate?.toTanggalIndonesia),
                        const SizedBox(height: 16),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Tutup"),
                          ),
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
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: _statusColor(item.status).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.assignment, color: _statusColor(item.status)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.itemName ?? "",
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(item.purpose ?? "-",
                        style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 6),
                          decoration: BoxDecoration(
                            color: _statusColor(item.status).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _statusText(item.status),
                            style: TextStyle(
                                color: _statusColor(item.status),
                                fontWeight: FontWeight.w600,
                                fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          item.borrowDate != null
                              ? item.borrowDate!.toTanggalIndonesia
                              : "-",
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(child: Text(value ?? "-", overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  Color _statusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'pending':
        return Colors.orangeAccent;
      case 'rejected':
        return Colors.redAccent;
      case 'returned':
        return Colors.blueAccent;
      case 'overdue':
        return Colors.deepPurple;
      default:
        return Colors.grey;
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
}

List<Widget> _buildActions(
    bool isSmall, ThemeData theme, BuildContext context) {
  return [
    (AllMaterial.isDesktop)
        ? ConstrainedBox(
            constraints: BoxConstraints(maxWidth: Get.width * 0.15),
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                      Theme.of(context).brightness == Brightness.dark
                          ? 0.4
                          : 0.2),
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      focusNode: controller.searchFocusNode,
                      controller: controller.searchController,
                      onChanged: (value) {
                        controller.searchQuery.value = value;
                      },
                      onTapOutside: (event) {
                        controller.searchFocusNode.unfocus();
                        controller.searchController.clear();
                        controller.searchQuery.value = "";
                      },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.primary,
                          )),
                    ),
                  ),
                  Obx(
                    () => (controller.searchQuery.value.isNotEmpty)
                        ? InkWell(
                            onTap: () {
                              controller.searchController.clear();
                              controller.searchQuery.value = "";
                            },
                            child: Icon(
                              Icons.clear,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          )
        : Expanded(
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                      Theme.of(context).brightness == Brightness.dark
                          ? 0.4
                          : 0.2),
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      focusNode: controller.searchFocusNode,
                      controller: controller.searchController,
                      onChanged: (value) {
                        controller.searchQuery.value = value;
                      },
                      onTapOutside: (event) {
                        controller.searchController.clear();
                        controller.searchQuery.value = "";
                        controller.searchFocusNode.unfocus();
                      },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.primary,
                          )),
                    ),
                  ),
                  Obx(
                    () => (controller.searchQuery.value.isNotEmpty)
                        ? InkWell(
                            onTap: () {
                              controller.searchController.clear();
                              controller.searchQuery.value = "";
                            },
                            child: Icon(
                              Icons.clear,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
    const SizedBox(width: 6),
    FilterActionBar(
      isSmall: isSmall,
      isFilter: controller.isFilter,
      countFilter: controller.countFilter,
      onFilter: () {
        // final statusFilter = FilterItem<String?>(
        //   label: "Status",
        //   type: FilterType.dropdown,
        //   options: PeminjamanController.listAllPeminjaman
        //       .map((e) => e.status)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterStatus,
        // );
        // final tingkatFilter = FilterItem<String?>(
        //   label: "Tingkat",
        //   type: FilterType.dropdown,
        //   options: PeminjamanController.listAllPeminjaman
        //       .map((e) => e.status)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterTingkat,
        // );
        // AllMaterial.openFilterDialog(
        //   title: "Event",
        //   context: context,
        //   onReset: () {
        //     controller.resetFilterEvent();
        //   },
        //   onApply: () {
        //     // controller.filterEvent(
        //     //   status: controller.filterStatus.value,
        //     //   tingkat: controller.filterTingkat.value,
        //     // );
        //   },
        //   items: [
        //     statusFilter.toWidget(
        //         context, (v) => controller.filterStatus.value = v),
        //     const SizedBox(height: 15),
        //     tingkatFilter.toWidget(
        //         context, (v) => controller.filterTingkat.value = v),
        //   ],
        // );
      },
      onResetFilter: () {
        controller.resetFilterEvent();
        controller.searchController.clear();
        controller.searchQuery.value = "";
      },
    ),
    if (AllMaterial.isGuru)
      Row(
        children: [
          const SizedBox(width: 6),
          (HomeController.isLarge.value)
              ? ElevatedButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Tambah'),
                  onPressed: () {
                    controller.selectedIndex.value = -1;
                    controller.openAdd();
                    HomeController.pageName.value = "Peminjaman";
                    HomeController.selectedBeforeAdd.value =
                        HomeController.selectedIndex.value;
                    HomeController.openTambahDataBaru(
                      items: BorrowForm(
                        controller: controller,
                      ),
                      name: "Peminjaman",
                      onSave: () {
                        // controller.savePeminjaman();
                      },
                      onCancel: () {
                        // controller.clearForm();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    minimumSize: const Size(40, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              : ElevatedButton(
                  onPressed: () {
                    controller.selectedIndex.value = -1;
                    controller.openAdd();
                    HomeController.pageName.value = "Peminjaman";
                    HomeController.selectedBeforeAdd.value =
                        HomeController.selectedIndex.value;
                    HomeController.openTambahDataBaru(
                      items: BorrowForm(
                        controller: controller,
                      ),
                      name: "Peminjaman",
                      onSave: () {
                        // controller.savePeminjaman();
                      },
                      onCancel: () {
                        // controller.clearForm();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    minimumSize: const Size(40, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Icon(Icons.add, size: 18),
                ),
        ],
      ),
  ];
}

class BorrowForm extends StatelessWidget {
  final PeminjamanController controller;
  const BorrowForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    InputDecoration inputDecoration(String hint, {RxString? error}) {
      return InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: theme.cardColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: theme.dividerColor.withOpacity(0.4),
          ),
        ),
        hintStyle: const TextStyle(fontWeight: FontWeight.normal),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.primary),
        ),
        errorText: error == null || error.value.isEmpty ? null : error.value,
      );
    }

    Widget inputField(Widget child,
        {required String label, bool isImportant = false}) {
      return SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(label,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(width: 4),
                if (isImportant)
                  Text("*",
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(color: Colors.red)),
              ],
            ),
            const SizedBox(height: 5),
            child,
          ],
        ),
      );
    }

    return Obx(() {
      if (PeminjamanController.isLoading.value) {
        return Center(
          child: AppLoadingIndicator(
              showText: true, message: "Memproses peminjaman..."),
        );
      }

      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              // Item (Dropdown)
              inputField(
                Obx(() {
                  return DropdownButtonFormField<int>(
                    value: controller.selectedItemId.value,
                    items: controller.itemsList
                        .map(
                          (c) => DropdownMenuItem(
                            value: c["id"] as int,
                            child: Text(c["name"] as String),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      controller.selectedItemId.value = v;
                      controller.handleChange();
                    },
                    decoration: inputDecoration("Pilih Item",
                        error: controller.itemError),
                  );
                }),
                label: "Item",
                isImportant: true,
              ),

              // Tanggal kembali (date picker)
              inputField(
                GestureDetector(
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate:
                          controller.expectedReturnDate.value ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      controller.expectedReturnDate.value = picked;
                      controller.handleChange();
                    }
                  },
                  child: AbsorbPointer(
                    child: Obx(() => TextField(
                          readOnly: true,
                          controller: TextEditingController(
                            text: controller.expectedReturnDate.value != null
                                ? DateFormat('yyyy-MM-dd').format(
                                    controller.expectedReturnDate.value!)
                                : '',
                          ),
                          decoration: inputDecoration("Tanggal Kembali",
                                  error: controller.dateError)
                              .copyWith(
                                  suffixIcon: const Icon(Icons.date_range)),
                        )),
                  ),
                ),
                label: "Batas Tanggal Kembali",
                isImportant: true,
              ),

              // Tujuan peminjaman
              inputField(
                TextField(
                  controller: controller.purposeC,
                  onChanged: (_) => controller.handleChange(),
                  maxLines: 3,
                  decoration: inputDecoration("Masukkan tujuan peminjaman",
                      error: controller.purposeError),
                ),
                label: "Tujuan Peminjaman",
                isImportant: true,
              ),
            ],
          ),
        ),
      );
    });
  }
}
