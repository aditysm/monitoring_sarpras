import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/data/models/filter_item_model.dart';
import 'package:sarpras_smeda/app/data/models/penghapusan_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';
import 'package:sarpras_smeda/app/utils/status_badge.dart';
import 'package:sarpras_smeda/app/utils/upload_placeholder.dart';

import '../controllers/penghapusan_controller.dart';

final controller = Get.put(PenghapusanController());

class PenghapusanView extends GetView<PenghapusanController> {
  const PenghapusanView({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      'Semua',
      'Menunggu',
      'Disetujui',
      'Ditolak',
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
                    if (PenghapusanController.isLoading.value &&
                        PenghapusanController.isLoadingFirst.value) {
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
                                  tabs: tabs.map((t) => Tab(text: t)).toList(),
                                  dividerColor:
                                      theme.dividerColor.withOpacity(0.4),
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TabBar(
                                  isScrollable: true,
                                  tabAlignment: TabAlignment.start,
                                  indicatorColor:
                                      Theme.of(context).colorScheme.primary,
                                  tabs: tabs.map((t) => Tab(text: t)).toList(),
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
                if (PenghapusanController.isLoading.value &&
                    PenghapusanController.isLoadingFirst.value) {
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
                                    controller.filteredPenghapusanPage;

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
                                                  child: PenghapusanItem(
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
  }
}

class PenghapusanItem extends StatelessWidget {
  final PenghapusanModel item;
  const PenghapusanItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const double imageHeight = 120;

    return Material(
      color: theme.cardColor,
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          // Detail dialog
          showDialog(
            context: context,
            builder: (_) => Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Judul + status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item.itemName ?? "-",
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _deletionStatusColor(item.status)
                                    .withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                _deletionStatusText(item.status ?? ""),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: _deletionStatusColor(item.status),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        if (item.itemPhoto != null &&
                            item.itemPhoto.toString().isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              item.itemPhoto!,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _placeholder(180, theme),
                            ),
                          ),
                        const SizedBox(height: 12),

                        Text("Alasan: ${item.reason ?? '-'}"),
                        const SizedBox(height: 8),
                        Text("Diminta oleh: ${item.requestedByName ?? '-'}"),
                        const SizedBox(height: 8),
                        Text(
                            "Tanggal: ${item.createdAt != null ? DateFormat('dd MMM yyyy').format(item.createdAt!) : '-'}"),

                        if (item.approvedBy != null) ...[
                          const SizedBox(height: 8),
                          Text("Disetujui oleh ID: ${item.approvedBy}"),
                        ],
                        if (item.approvedAt != null) ...[
                          const SizedBox(height: 8),
                          Text(
                              "Disetujui pada: ${DateFormat('dd MMM yyyy').format(item.approvedAt!)}"),
                        ],

                        const SizedBox(height: 20),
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
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Foto barang
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: (item.itemPhoto != null &&
                        item.itemPhoto.toString().isNotEmpty)
                    ? Image.asset(
                        item.itemPhoto!,
                        height: imageHeight,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _placeholder(imageHeight, theme),
                      )
                    : _placeholder(imageHeight, theme),
              ),
              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nama barang
                        Text(
                          item.itemName ?? "-",
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),

                        // Diminta oleh
                        Text(
                          "Alasan: ${item.reason ?? '-'}",
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),

                        // Diminta oleh
                        Text(
                          "Oleh: ${item.requestedByName ?? '-'}",
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 15),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          _deletionStatusColor(item.status).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _deletionStatusText(item.status ?? ""),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _deletionStatusColor(item.status),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _placeholder(double height, ThemeData theme) {
    return Container(
      height: height,
      width: double.infinity,
      color: theme.colorScheme.surfaceContainerHighest,
      child: const Center(
        child: Icon(Icons.broken_image, size: 40, color: Colors.white70),
      ),
    );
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
        //   options: PenghapusanController.listAllPenghapusan
        //       .map((e) => e.itemName)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterStatus,
        // );

        // final tingkatFilter = FilterItem<String?>(
        //   label: "Tingkat",
        //   type: FilterType.dropdown,
        //   options: PenghapusanController.listAllPenghapusan
        //       .map((e) => e.itemName)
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
    if (!AllMaterial.isAdmin)
      Row(
        children: [
          const SizedBox(width: 6),
          (HomeController.isLarge.value)
              ? ElevatedButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Tambah'),
                  onPressed: () {
                    controller.selectedIndex.value = -1;
                    // controller.openAdd();
                    HomeController.pageName.value = "Peminjaman";
                    HomeController.selectedBeforeAdd.value =
                        HomeController.selectedIndex.value;
                    HomeController.openTambahDataBaru(
                      items: DeletionForm(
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
                    // controller.openAdd();
                    HomeController.pageName.value = "Peminjaman";
                    HomeController.selectedBeforeAdd.value =
                        HomeController.selectedIndex.value;
                    HomeController.openTambahDataBaru(
                      items: DeletionForm(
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

Color _deletionStatusColor(String? status) {
  switch (status) {
    case 'approved':
      return Colors.green;
    case 'pending':
      return Colors.orangeAccent;
    case 'rejected':
      return Colors.redAccent;
    default:
      return Colors.grey;
  }
}

String _deletionStatusText(String? status) {
  switch (status) {
    case 'approved':
      return 'Disetujui';
    case 'pending':
      return 'Menunggu';
    case 'rejected':
      return 'Ditolak';
    default:
      return status ?? "-";
  }
}

class DeletionForm extends StatelessWidget {
  final PenghapusanController controller;
  const DeletionForm({super.key, required this.controller});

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
        width: 350,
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
      if (PenghapusanController.isLoading.value) {
        return const Center(
          child:
              AppLoadingIndicator(showText: true, message: "Memproses aksi..."),
        );
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            // Item (Dropdown)
            inputField(
              Obx(() {
                final value = controller.selectedItem.value.isNotEmpty
                    ? controller.selectedItem.value
                    : null;
                return DropdownButtonFormField<String>(
                  value: value,
                  items: controller.itemList
                      .map((item) => DropdownMenuItem(
                            value: item["id"].toString(),
                            child: Text(item["name"].toString()),
                          ))
                      .toList(),
                  onChanged: (v) {
                    controller.selectedItem.value = v ?? '';
                  },
                  decoration: inputDecoration("Pilih item"),
                );
              }),
              label: "Item",
              isImportant: true,
            ),

            // Alasan
            inputField(
              TextField(
                controller: controller.reasonC,
                maxLines: 3,
                onChanged: (_) => controller.handleChange(),
                decoration: inputDecoration("Tuliskan alasan penghapusan",
                    error: controller.reasonError),
              ),
              label: "Alasan Penghapusan",
              isImportant: true,
            ),

            // Upload Foto
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Foto Barang",
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: UploadPlaceholder(
                    isSampul: true,
                    url: controller.photoUrl,
                    onFileSelected: (f) {
                      controller.filePhoto.value = f;
                      controller.handleChange(f?.path ?? "");
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
