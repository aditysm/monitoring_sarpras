import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/data/models/filter_item_model.dart';
import 'package:sarpras_smeda/app/data/models/maintenance_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';

import '../controllers/maintenance_controller.dart';

final controller = Get.put(MaintenanceController());

class MaintenanceView extends GetView<MaintenanceController> {
  const MaintenanceView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final tabs = <String>[
        'Semua',
        'Dilaporkan',
        'Dalam Proses',
        'Selesai',
        'Dibatalkan',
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
                      if (MaintenanceController.isLoading.value &&
                          MaintenanceController.isLoadingFirst.value) {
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
                  if (MaintenanceController.isLoading.value &&
                      MaintenanceController.isLoadingFirst.value) {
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
                                      controller.filteredMaintenancePage;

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
                                                : "Belum ada Maintenance",
                                            style: theme.textTheme.titleMedium
                                                ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: theme
                                                        .colorScheme.onSurface
                                                        .withOpacity(0.7)),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            "Klik tombol '+ Tambah' untuk membuat Maintenance baru.",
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
                                                  child: ConstrainedBox(
                                                    constraints: BoxConstraints(
                                                        minHeight: 180),
                                                    child: MaintenanceItem(
                                                      item: filtered[index],
                                                    ),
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
              //   final filtered = controller.filteredMaintenancePage;

              //   return SingleChildScrollView(
              //     padding: const EdgeInsets.all(16),
              //     child: Wrap(
              //       spacing: 16,
              //       runSpacing: 16,
              //       children: List.generate(filtered.length, (index) {
              //         return ConstrainedBox(
              //           constraints: BoxConstraints(
              //               maxWidth: isSmall ? Get.width : Get.width / 4),
              //           child: MaintenanceItem(item: filtered[index]),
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

class MaintenanceItem extends StatelessWidget {
  final MaintenanceModel item;
  const MaintenanceItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  borderRadius: BorderRadius.circular(12),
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

                          // Deskripsi masalah
                          Text(
                            "Masalah: ${item.issueDescription ?? '-'}",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),

                          // Deskripsi perbaikan
                          if (item.repairDescription != null) ...[
                            Text(
                              "Perbaikan: ${item.repairDescription}",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                          ],

                          // Teknisi
                          Row(
                            children: [
                              const Icon(Icons.engineering, size: 18),
                              const SizedBox(width: 6),
                              Text("Teknisi: ${item.technician ?? '-'}"),
                            ],
                          ),
                          const SizedBox(height: 6),

                          // Tanggal mulai
                          Row(
                            children: [
                              const Icon(Icons.calendar_today, size: 18),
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
                              const Icon(Icons.check_circle, size: 18),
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
                                const Icon(Icons.attach_money, size: 18),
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
                              onPressed: () => Navigator.pop(context),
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _statusColor(item.status).withOpacity(0.15),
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
                    const Icon(Icons.engineering, size: 16, color: Colors.grey),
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
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    "Dilaporkan: ${DateFormat('dd MMM yyyy').format(item.createdAt ?? DateTime.now())}",
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),

              const SizedBox(height: 8),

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
    );
  }
}

Color _statusColor(String? status) {
  switch (status?.toLowerCase()) {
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
        //   options: MaintenanceController.listAllMaintenance
        //       .map((e) => e.status)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterStatus,
        // );
        // final tingkatFilter = FilterItem<String?>(
        //   label: "Tingkat",
        //   type: FilterType.dropdown,
        //   options: MaintenanceController.listAllMaintenance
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
                  HomeController.pageName.value = "Maintenance";
                  HomeController.selectedBeforeAdd.value =
                      HomeController.selectedIndex.value;
                  HomeController.openTambahDataBaru(
                    items: MaintenanceForm(
                      controller: controller,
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
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                  HomeController.pageName.value = "Maintenance";
                  HomeController.selectedBeforeAdd.value =
                      HomeController.selectedIndex.value;
                  HomeController.openTambahDataBaru(
                    items: MaintenanceForm(
                      controller: controller,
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
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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

class MaintenanceForm extends StatelessWidget {
  final MaintenanceController controller;
  const MaintenanceForm({super.key, required this.controller});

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
      if (MaintenanceController.isLoading.value) {
        return Center(
          child: AppLoadingIndicator(
            showText: true,
            message: "Menyimpan data perawatan...",
          ),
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
                        .map((c) => DropdownMenuItem(
                            value: c["id"] as int, child: Text(c["name"])))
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

              // Issue description (required)
              inputField(
                TextField(
                  controller: controller.issueC,
                  onChanged: (_) => controller.handleChange(),
                  maxLines: 3,
                  decoration: inputDecoration("Masalah yang ditemukan",
                      error: controller.issueError),
                ),
                label: "Deskripsi Masalah",
                isImportant: true,
              ),

              // Repair description (optional)
              inputField(
                TextField(
                  controller: controller.repairC,
                  onChanged: (_) => controller.handleChange(),
                  maxLines: 3,
                  decoration: inputDecoration("Perbaikan yang dilakukan"),
                ),
                label: "Deskripsi Perbaikan",
              ),

              // Cost
              inputField(
                TextField(
                  controller: controller.costC,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Biaya (Rp)"),
                ),
                label: "Biaya",
              ),

              // Technician
              inputField(
                TextField(
                  controller: controller.technicianC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Nama teknisi"),
                ),
                label: "Teknisi",
              ),

              // Start date
              inputField(
                GestureDetector(
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: controller.startDate.value ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      controller.startDate.value = picked;
                      controller.handleChange();
                    }
                  },
                  child: AbsorbPointer(
                    child: Obx(() => TextField(
                          readOnly: true,
                          controller: TextEditingController(
                            text: controller.startDate.value != null
                                ? DateFormat('yyyy-MM-dd')
                                    .format(controller.startDate.value!)
                                : '',
                          ),
                          decoration: inputDecoration("Tanggal mulai").copyWith(
                              suffixIcon: const Icon(Icons.date_range)),
                        )),
                  ),
                ),
                label: "Tanggal Mulai",
              ),

              // End date
              inputField(
                GestureDetector(
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: controller.endDate.value ??
                          controller.startDate.value ??
                          DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      controller.endDate.value = picked;
                      controller.handleChange();
                    }
                  },
                  child: AbsorbPointer(
                    child: Obx(() => TextField(
                          readOnly: true,
                          controller: TextEditingController(
                            text: controller.endDate.value != null
                                ? DateFormat('yyyy-MM-dd')
                                    .format(controller.endDate.value!)
                                : '',
                          ),
                          decoration: inputDecoration("Tanggal selesai")
                              .copyWith(
                                  suffixIcon: const Icon(Icons.date_range)),
                        )),
                  ),
                ),
                label: "Tanggal Selesai",
              ),
            ],
          ),
        ),
      );
    });
  }
}
